#!/usr/bin/env bash
set -euo pipefail
kubeconform -strict -summary -kubernetes-version 1.31.0 flask-deployment.yaml flask-service.yaml
sed 's#IMAGE_PLACEHOLDER#nextwork-flask-backend:latest#' flask-deployment.yaml | kubectl apply --dry-run=server -f -
kubectl apply --dry-run=server -f flask-service.yaml
echo "PASS: manifests valid"
