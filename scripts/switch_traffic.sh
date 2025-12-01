#!/usr/bin/env bash
NAMESPACE=smart-blue-green

kubectl patch svc smart-app -n $NAMESPACE -p '{"spec":{"selector":{"app":"smart-app","version":"green"}}}'
