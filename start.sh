#!/bin/bash
set -e

# Colors for better readability
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Starting ELK Infrastructure...${NC}"

# Start containers in detached mode
docker compose up -d

echo -e "${BLUE}Waiting for services to become healthy (this may take 1-2 minutes)...${NC}"

# Loop to check status
until [ "$(docker inspect -f {{.State.Health.Status}} elasticsearch)" == "healthy" ]; do
    printf "."
    sleep 2
done

echo -e "\n${GREEN}✔ Elasticsearch is Healthy!${NC}"
echo -e "${GREEN}✔ Logstash is starting...${NC}"
echo -e "${GREEN}✔ Kibana UI available at: http://localhost:5601${NC}"