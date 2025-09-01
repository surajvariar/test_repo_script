#!/bin/bash

USERNAME=$1
SSH_PUB_KEY_FILE=$2

if [ -z "$USERNAME" ] || [ -z "$SSH_PUB_KEY_FILE" ]; then
    echo "Usage: $0 <username> <path_to_public_key_file>"
    exit 1
fi

if [ ! -f "$SSH_PUB_KEY_FILE" ]; then
    echo "Error: SSH public key file '$SSH_PUB_KEY_FILE' not found."
    exit 1
fi

# Create the user if they don't exist
if id "$USERNAME" &>/dev/null; then
    echo "User '$USERNAME' already exists."
else
    echo "Creating user '$USERNAME'..."
    sudo useradd -m "$USERNAME"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to create user '$USERNAME'."
        exit 1
    fi
    echo "User '$USERNAME' created."
fi

# Set up SSH directory and authorized_keys
HOME_DIR="/home/$USERNAME"
SSH_DIR="${HOME_DIR}/.ssh"
AUTHORIZED_KEYS_FILE="${SSH_DIR}/authorized_keys"

echo "Setting up SSH key for '$USERNAME'..."
sudo -u "$USERNAME" mkdir -p "$SSH_DIR"
sudo chmod 700 "$SSH_DIR"

sudo -u "$USERNAME" cp "$SSH_PUB_KEY_FILE" "$AUTHORIZED_KEYS_FILE"
sudo chmod 600 "$AUTHORIZED_KEYS_FILE"

echo "SSH key deployed for user '$USERNAME'."
echo "Consider setting a password for the user if needed: sudo passwd $USERNAME"