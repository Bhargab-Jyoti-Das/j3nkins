#!/bin/bash
set -e

# Generate host keys if not present
#ssh-keygen -A

# Start SSH
exec /usr/sbin/sshd -D
