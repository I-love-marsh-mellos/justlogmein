#!/bin/bash

read -p "Enter server username: " SERVER_USER
read -p "Enter server IP or host: " SERVER_HOST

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

echo "Adding key to SSH Server"
ssh-copy-id -i "${KEY_FILE}.pub" "$SERVER_USER@$SERVER_HOST"

if ssh -o BatchMode=yes "$SERVER_USER@$SERVER_HOST" "echo 'Passwordless SSH setup complete'"; then
    # Success
else
    echo "SSH setup failed"
fi

echo "Connect with ssh $SERVER_USER@$SERVER_HOST"