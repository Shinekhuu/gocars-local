# gocars-local

Local development environment for GoCars backend services.

This repository provides Docker Compose, Makefile automation, and environment templates required to run the GoCars platform locally.

## Architecture

```mermaid
flowchart TD
    DEV[Developer]

    LOCAL[gocars-local<br/>Docker Compose + Make]

    AUTH[auth-service<br/>Authentication Service]
    API[gocars-api<br/>Auto Parts API]

    DEV --> LOCAL

    LOCAL --> AUTH
    LOCAL --> API

    AUTH <--> API
```

## Related Repositories

### gocars-api

Auto parts inventory and catalog API.

Repository:
https://github.com/Shinekhuu/gocars-api

### auth-service

Authentication and authorization service.

Repository:
https://github.com/Shinekhuu/auth-service

## Repository Structure

```text
local/
├── docker-compose.yml
├── Makefile
└── env/
    ├── .api.example.env
    ├── .auth.example.env
    └── .infra.example.env
```

## Prerequisites

* Docker
* Docker Compose
* GNU Make
* Git

## Environment Setup

Create environment files from the provided templates.

```bash
cp local/env/.api.env.example local/dev/.api.env
cp local/env/.auth.env.example local/dev/.auth.env
cp local/env/.infra.env.example local/dev/.infra.env
```

Update the environment variables according to your local setup.

## Usage

### Start Services

```bash
make up
```

### Build and Start Services

```bash
make build
```

### Rebuild Services

```bash
make rebuild
```

### View Logs

```bash
make logs
```

### List Running Containers

```bash
make ps
```

### Stop Services

```bash
make down
```

## Environment Selection

Development environment is used by default.

```bash
make up
```

Run with a specific environment:

```bash
make up ENV=staging
```

```bash
make up ENV=production
```

## Available Commands

| Command        | Description                   |
| -------------- | ----------------------------- |
| `make up`      | Start all services            |
| `make down`    | Stop all services             |
| `make build`   | Build and start services      |
| `make rebuild` | Recreate and rebuild services |
| `make logs`    | Follow container logs         |
| `make ps`      | Show running containers       |

## Security

This repository contains only local development tooling and environment templates.

Do not commit:

* `.env`
* `.api.env`
* `.auth.env`
* `.infra.env`
* Secrets
* API keys
* Production credentials

Only commit example environment files.

## License

This project is intended for local development and internal engineering workflows.