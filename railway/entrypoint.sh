#!/bin/sh
set -e

# Substitute environment variables in config.yaml
envsubst < /app/config.yaml.template > /app/config.yaml

echo "Generated config.yaml with environment variables"

# Create the database schema before the server starts; the server no longer
# does this itself. Safe to repeat on every deploy.
if [ "$1" = "memmachine-server" ] && [ "$#" -eq 1 ]; then
    memmachine-server prepare
fi

# Run the original command
exec "$@"
