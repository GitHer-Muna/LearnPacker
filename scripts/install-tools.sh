#!/bin/bash

set -euxo pipefail

echo "Installing required packages..."

sudo apt-get update

sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
    nginx \
    git \
    curl \
    jq

sudo systemctl enable nginx

echo "Verifying installations..."

nginx -v
git --version
curl --version
jq --version

echo "Installation completed successfully."