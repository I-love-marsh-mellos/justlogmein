# JustLogMeIn!

Tired of typing your login 200 times a day?
**JustLogMeIn** is here to fix that problem!
works on Windows and Linux, regardless of which one is the server.

These scripts automates the setup of key based ssh login.

## Windows Clients
```powershell
irm https://raw.githubusercontent.com/I-love-marsh-mellos/justlogmein/refs/heads/main/setup_passwordless_ssh.ps1 | iex
```

If Windows blocks the script
```powershell
powershell -ExecutionPolicy Bypass -Command "irm 'https://raw.githubusercontent.com/I-love-marsh-mellos/justlogmein/refs/heads/main/setup_passwordless_ssh.ps1' | iex"
```

Install OpenSSH Client if not already installed (Administrator Privileges required)
```powershell
Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
```

## Linux Clients
```
curl https://raw.githubusercontent.com/I-love-marsh-mellos/justlogmein/refs/heads/main/setup_passwordless_ssh.sh | sh
```

If you don't have curl for whatever reason (wget)
```
wget https://raw.githubusercontent.com/I-love-marsh-mellos/justlogmein/refs/heads/main/setup_passwordless_ssh.sh
chmod +x setup_passwordless_ssh.sh
./setup_passwordless_ssh.sh
```

## Or if you really want to, just download the whole repo
```
https://github.com/I-love-marsh-mellos/justlogmein
cd justlogmein
```

---
![A windows computer setting up linux ssh server](image.png)
No password needed!