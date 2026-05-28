# SecureShop — Architecture Documentation

## Overview
SecureShop is a production-grade secure e-commerce microservices platform
built on Kubernetes. It demonstrates defence-in-depth security across all
layers of the stack.

## Architecture Diagram
      Internet
          ↓
      [Ingress — nginx]
          ↓
  [Frontend Service — nginx:1.25-alpine]
          ↓
  [Backend API Service — python:3.11-slim]
      ↙         ↘
[Auth Service]  [PostgreSQL — StatefulSet]

## Services

| Service | Image | Type | Port |
|---------|-------|------|------|
| Frontend | nginx:1.25-alpine | NodePort | 80 |
| Backend | python:3.11-slim | ClusterIP | 5000 |
| Auth | python:3.11-slim | ClusterIP | 8080 |
| PostgreSQL | postgres:15-alpine | ClusterIP | 5432 |

## Security Layers

| Layer | Tool | What it does |
|-------|------|-------------|
| 1 | RBAC | Least privilege per service account |
| 2 | Network Policies | Zero trust pod-to-pod traffic |
| 3 | Pod Security Standards | Restricted profile on all namespaces |
| 4 | Trivy | Image and manifest vulnerability scanning |
| 5 | Secrets | Base64 encoded, RBAC protected |
| 6 | Resource Limits | Every pod has requests and limits |
| 7 | Falco | Runtime threat detection with custom rules |

## Namespaces
- `secureshop-dev` — development environment
- `secureshop-prod` — production environment

## Data Layer
PostgreSQL runs as a StatefulSet with a PersistentVolumeClaim (1Gi dev,
10Gi prod). Data survives pod restarts. Schema managed by a one-time
migration Job on deploy.

## Automation
- **DB Migration Job** — runs once on deploy, creates all tables
- **Backup CronJob** — runs nightly at midnight, dumps full database
- **HPA** — frontend scales 2-6 pods, backend scales 2-8 pods at 60% CPU

## Helm
The entire platform is packaged as a Helm chart with separate values
files for dev and prod environments. One command deploys everything:

```bash
# Dev
helm install secureshop-dev ./helm/secureshop -f helm/secureshop/values-dev.yaml -n secureshop-dev

# Prod
helm install secureshop-prod ./helm/secureshop -f helm/secureshop/values-prod.yaml -n secureshop-prod
```

## Security Decisions

**Why alpine images?**
Alpine-based images are significantly smaller than full Linux images,
reducing the attack surface and the number of potential vulnerabilities.

**Why StatefulSet for PostgreSQL?**
StatefulSets guarantee stable pod identity and persistent storage
reconnection across restarts — critical for databases.

**Why zero-trust Network Policies?**
Default deny-all means no pod can communicate unless explicitly allowed.
This limits blast radius if any single service is compromised.

**Why Falco custom rules?**
Generic Falco rules catch broad threats. Custom rules catch
SecureShop-specific anomalies like shells inside the frontend
or outbound connections from the database.
