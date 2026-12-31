$ErrorActionPreference = "Stop"

function Detect-OS {
    param (
        [string]$User,
        [string]$HostName
    )
    
    Write-Host "Detecting remote operating system"

    $RawOS = & ssh "${User}@${HostName}" 'powershell.exe; cmd /c "echo Windows"; echo Linux'
    if ($LASTEXITCODE -eq 255) {
        Write-Host "SSH connection failed"
        return $null
    }

    if ($RawOS -match "Windows") {
        $OS = "windows"
    } else {
        $OS = "linux"
    }
}

$SERVER_USER = Read-Host "Enter server username"
$SERVER_HOST = Read-Host "Enter server IP or host"

$REMOTE_OS = Detect-OS $SERVER_USER $SERVER_HOST

if (-not $REMOTE_OS) {
    exit 1
}

$SSH_DIR = Join-Path $env:USERPROFILE ".ssh"
$KEY_FILE = Join-Path $SSH_DIR "id_ed25519"
$PUBLIC_KEY = "$KEY_FILE.pub"

New-Item -ItemType Directory -Force -Path $SSH_DIR | Out-Null

if (-not (Test-Path $KEY_FILE)) {
    Write-Host "Generating SSH key"

    & ssh-keygen -t ed25519 -f $KEY_FILE -N ""

    if ($LASTEXITCODE -ne 0) {
        Write-Host "SSH key generation failed"
        exit 1
    }
} else {
    Write-Host "Using existing SSH key"
}

if ($REMOTE_OS -eq "windows") {

} else {
    Write-Host "Adding key to Linux SSH server"

    # Windows doesn't have ssh-copy-id

    $RemoteTemp = "/tmp/sshkey-$([guid]::NewGuid().ToString('N')).pub"

    & scp $PUBLIC_KEY "${SERVER_USER}@${SERVER_HOST}:${RemoteTemp}"

    if ($LASTEXITCODE -ne 0) {
        Write-Host "Public key transfer failed"
        exit 1
    }

    $RemoteCommand = "mkdir -p ~/.ssh && touch ~/.ssh/authorized_keys && cat $RemoteTemp >> ~/.ssh/authorized_keys && chmod 700 ~/.ssh && chmod 600 ~/.ssh/authorized_keys && rm -f $RemoteTemp"

    & ssh "${SERVER_USER}@${SERVER_HOST}" $RemoteCommand

    if ($LASTEXITCODE -ne 0) {
        Write-Host "Linux public key install failed"
        exit 1
    }
}