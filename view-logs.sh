#!/bin/bash

# Usage:
# ./view-logs.sh           -> Shows interleaved logs for all services
# ./view-logs.sh kibana    -> Tails logs for Kibana only

if [ -z "$1" ]; then
  echo "Displaying combined logs for all services (Ctrl+C to stop)..."
  docker compose logs -f
else
  echo "Tailing logs for: $1..."
  docker logs -f "$1"
fi