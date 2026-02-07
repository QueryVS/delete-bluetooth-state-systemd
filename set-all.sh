#!/bin/bash

set -e

if [[ $(id -u) -eq 0 ]]; then
    cp bt-hci-reset /lib/systemd/system-sleep/
    chmod +x /lib/systemd/system-sleep/bt-hci-reset
    echo "ok"

else
    echo "must be root user"
fi
