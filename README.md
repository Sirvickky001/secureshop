# SecureShop — Secure E-Commerce on Kubernetes

A production-grade microservices platform demonstrating defence-in-depth
security on Kubernetes.

## What's Inside
Frontend  → nginx serving a React-style shoe shop landing page
Backend   → Python/Flask API
Auth      → Authentication service
Database  → PostgreSQL with persistent storage

## Security Stack

- RBAC — least privilege per service
- Network Policies — zero trust between pods
- Pod Security Standards — restricted profile
- Trivy — image and manifest scanning
- Secrets — RBAC protected sensitive data
- Resource Limits — every pod capped
- Falco — runtime threat detection with custom rules
- Helm — repeatable deployments across environments

## Prerequisites

- Minikube running
- kubectl configured
- Helm 3 installed
- Trivy installed
- Falco installed via Helm

## Quick Start

```bash
# Clone the repo
git clone https://github.com/Sirvickky001/secureshop.git
cd secureshop

# Start Minikube
minikube start --memory=2200 --cpus=2
minikube addons enable ingress
minikube addons enable metrics-server

# Deploy to dev
helm install secureshop-dev ./helm/secureshop \
  -f helm/secureshop/values-dev.yaml \
  -n secureshop-dev

# Deploy to prod
helm install secureshop-prod ./helm/secureshop \
  -f helm/secureshop/values-prod.yaml \
  -n secureshop-prod
```

## Access the App

```bash
minikube service frontend-svc -n secureshop-dev --url
```

## Run Security Scans

```bash
bash trivy/scan-all.sh
```

## Check Runtime Threats

```bash
kubectl logs daemonset/falco -n falco -f
```

## Project Structure
secureshop/
├── helm/
│   └── secureshop/
│       ├── Chart.yaml
│       ├── values.yaml
│       ├── values-dev.yaml
│       ├── values-prod.yaml
│       └── templates/
├── falco/
│   ├── custom-rules.yaml
│   └── falco-values.yaml
├── trivy/
│   └── scan-all.sh
├── docs/
│   └── architecture.md
└── README.md

## CV Description

> "Built and secured a production-grade microservices platform on Kubernetes
> implementing defence-in-depth security including RBAC, Network Policies,
> Pod Security Standards, runtime threat detection with Falco, vulnerability
> scanning with Trivy, and packaged as a Helm chart for repeatable deployments
> across dev and production environments."

## Author
Victor — Kubernetes & DevSecOps Learning Journey

