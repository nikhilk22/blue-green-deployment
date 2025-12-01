#!/usr/bin/env bash
IMAGE=${1}
NAMESPACE=smart-blue-green
kubectl apply -f k8s/namespace.yaml
kubectl set image -n $NAMESPACE deployment/smart-app-green smart-app=$IMAGE || kubectl apply -f k8s/deployment-green.yaml
