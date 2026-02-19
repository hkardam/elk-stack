#!/bin/bash
set -e

RED='\033[0;31m'
NC='\033[0m'

echo -e "${RED}Stopping ELK Infrastructure...${NC}"

# 'stop' pauses the services. Use 'down' if you want to remove containers/networks entirely.
if [[ "${1-}" == "--hard" ]]; then
    echo "Performing hard reset (removing containers)..."
    docker compose down
else
    docker compose stop
fi

echo -e "${RED}Stack stopped.${NC}"