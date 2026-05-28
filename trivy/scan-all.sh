#!/bin/bash

echo "============================================"
echo "   SecureShop — Trivy Security Scan"
echo "============================================"

# Colour codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo -e "${YELLOW}[1/5] Scanning nginx:1.25-alpine...${NC}"
trivy image --severity HIGH,CRITICAL nginx:1.25-alpine
echo ""

echo -e "${YELLOW}[2/5] Scanning python:3.11-slim...${NC}"
trivy image --severity HIGH,CRITICAL python:3.11-slim
echo ""

echo -e "${YELLOW}[3/5] Scanning postgres:15-alpine...${NC}"
trivy image --severity HIGH,CRITICAL postgres:15-alpine
echo ""

echo -e "${YELLOW}[4/5] Scanning Helm templates for misconfigs...${NC}"
trivy config secureshop/helm/secureshop/templates/
echo ""

echo -e "${YELLOW}[5/5] Scanning Helm values files...${NC}"
trivy config secureshop/helm/secureshop/values.yaml
echo ""

echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}   Scan complete.${NC}"
echo -e "${GREEN}============================================${NC}"
