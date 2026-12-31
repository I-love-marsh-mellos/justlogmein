#!/bin/bash

detect_os() {
    local USER="$1"
    local HOST="$2"

    echo "Detecting remote operating system"

    local RAW_OS=$(ssh "$USER@$HOST" 'powershell.exe; cmd /c "echo Windows"; echo Linux')
    if [ $? -eq 255 ]; then
        echo "SSH connection failed"
        return 1;
    fi

    if grep -q "Windows" <<< "$RAW_OS"; then
        OS="windows"
    else
        OS="linux"
    fi

    echo "OS: $OS"
    REMOTE_OS=$OS
}

read -p "Enter server username: " SERVER_USER
read -p "Enter server IP or host: " SERVER_HOST

detect_os $SERVER_USER $SERVER_HOST

SSH_DIR="$HOME/.ssh"
KEY_FILE="$SSH_DIR/id_ed25519"

mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

# Create SSH key if it doesn't exist
if [ ! -f "$KEY_FILE" ]; then
    echo "Generating SSH Key"
    ssh-keygen -t ed25519 -f "$KEY_FILE" -N ""
else
    echo "Using existing SSH key"
fi

# TODO: implement windows setup because windows likes to be different

echo "Adding key to SSH Server"
ssh-copy-id -i "${KEY_FILE}.pub" "$SERVER_USER@$SERVER_HOST"

if ssh -o BatchMode=yes "$SERVER_USER@$SERVER_HOST" "echo 'Passwordless SSH setup complete'"; then
    echo ""
else
    echo "SSH setup failed"
fi

echo "Connect with ssh $SERVER_USER@$SERVER_HOST"