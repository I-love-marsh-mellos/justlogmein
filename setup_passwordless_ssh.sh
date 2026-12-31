#!/bin/bash

read -p "Enter server username: " SERVER_USER
read -p "Enter server IP or host: " SERVER_HOST

SSH_DIR="$HOME/.ssh"
KEY_FILE="$SSH_DIR/id_ed25519"