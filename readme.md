# ELK Stack – Local Dev Infrastructure

A lightweight, self-contained ELK (Elasticsearch, Logstash, Kibana) stack for local development logging and observability.

## Quick Start

```bash
# Make scripts executable (first time only)
chmod +x *.sh

# Start the stack
./start.sh

# Open Kibana
open http://localhost:5601
```

## Scripts

| Script | Usage | Description |
| :--- | :--- | :--- |
| `start.sh` | `./start.sh` | Starts all containers and waits until Elasticsearch is healthy before confirming readiness. |
| `stop.sh` | `./stop.sh` | Stops containers but preserves state (good for daily use). |
| | `./stop.sh --hard` | Removes containers and networks entirely (`docker compose down`). Use after config changes. |
| `view-logs.sh` | `./view-logs.sh` | Tails combined logs from all services. |
| | `./view-logs.sh kibana` | Tails logs for a specific container only. |

## Services & Ports

| Service | Port | URL / Address |
| :--- | :--- | :--- |
| Elasticsearch | `9200` | [http://localhost:9200](http://localhost:9200) |
| Kibana | `5601` | [http://localhost:5601](http://localhost:5601) |
| Logstash (Beats input) | `5044` | `localhost:5044` |
| Logstash (Monitoring API) | `9600` | `localhost:9600` |

> [!TIP]
> Inside Docker, use the container names as hostnames (e.g. `http://elasticsearch:9200`, `logstash:5044`).

## Configuration

All services are defined in `docker-compose.yml`.

| Setting | Value | Notes |
| :--- | :--- | :--- |
| Elasticsearch discovery | `single-node` | No cluster coordination overhead. |
| Security (xpack) | **Disabled** | Suitable for local dev only. |
| Logstash pipeline | Mounted from `./logstash/pipeline/` | Edit `logstash.conf` to define your ingest rules. |
| Data persistence | Docker volume `elasticsearch-data` | Survives `docker compose stop`; removed on `docker compose down -v`. |
| Restart policy | `unless-stopped` | Containers auto-restart on Docker daemon restart. |

## Resource Limits

The stack is tuned to stay lightweight alongside your IDE and other tools.

| Service | Heap (JVM) | Memory Limit | Memory Reservation |
| :--- | :--- | :--- | :--- |
| Elasticsearch | 512 MB (`-Xms512m -Xmx512m`) | 2 GB | 1 GB |
| Logstash | 256 MB (`-Xms256m -Xmx256m`) | — | — |

**Monitor live resource usage:**

```bash
docker stats
```

## Project Structure

```
.
├── docker-compose.yml   # Service definitions & resource limits
├── start.sh             # Health-checked startup script
├── stop.sh              # Graceful stop / hard reset
├── view-logs.sh         # Log tailing utility
└── logstash/
    └── pipeline/
        └── logstash.conf  # Logstash ingest pipeline config
```

## Health Checks

Elasticsearch has a built-in health check configured in `docker-compose.yml`:

- **Interval:** every 10 s
- **Timeout:** 5 s
- **Retries:** 5

Logstash and Kibana use `depends_on` with `condition: service_healthy` so they only start once Elasticsearch is ready.