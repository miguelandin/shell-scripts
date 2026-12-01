#!/usr/bin/env bash
set -euo pipefail

echo "[!] All docker images and containers will be deleted FOREVER"
read -rp "to confirm type 'deletedocker': " confirmation

if [[ "$confirmation" != "deletedocker" ]]; then
    echo "Operatoin canceled. All fine"
    exit 1
fi

sudo -v

echo "Deleting containers..."
containers=$(sudo docker ps -aq)
if [[ -n "$containers" ]]; then
    sudo docker rm -f $containers
else
    echo "No containers to delete"
fi

echo "Deleting images..."
images=$(sudo docker images -aq)
if [[ -n "$images" ]]; then
    sudo docker rmi -f $images
else
    echo "No images to delete"
fi

echo "Cleaning done, hope you didn't messed up"
