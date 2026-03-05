#!/bin/bash

TIMEOUT=300   # 5 minutes
CONTAINER="windows"

while true; do
    # Check if container is running
    if podman ps --format "{{.Names}}" | grep -q "^$CONTAINER$"; then
        
        # Check if RDP port is active
        if ! ss -tn | grep -q ":3388"; then
            sleep $TIMEOUT
            
            # Check again after timeout
            if ! ss -tn | grep -q ":3388"; then
                podman stop $CONTAINER
            fi
        fi
    fi

    sleep 60
done
