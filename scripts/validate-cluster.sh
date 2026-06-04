#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${CLUSTER_NAME:-}"
AWS_REGION="${AWS_REGION:-us-east-1}"
TIMEOUT_SECONDS="${TIMEOUT_SECONDS:-300}"

usage() {
  echo "Usage: CLUSTER_NAME=<name> [AWS_REGION=<region>] $0"
  exit 1
}

[[ -n "${CLUSTER_NAME}" ]] || usage

command -v aws >/dev/null 2>&1 || { echo "aws CLI is required"; exit 1; }
command -v kubectl >/dev/null 2>&1 || { echo "kubectl is required"; exit 1; }

echo "==> Checking EKS cluster status in AWS"
status="$(aws eks describe-cluster \
  --region "${AWS_REGION}" \
  --name "${CLUSTER_NAME}" \
  --query 'cluster.status' \
  --output text)"

if [[ "${status}" != "ACTIVE" ]]; then
  echo "Cluster status is ${status}, expected ACTIVE"
  exit 1
fi

echo "==> Updating kubeconfig"
export CLUSTER_NAME AWS_REGION
"$(dirname "$0")/get-kubeconfig.sh"

echo "==> Waiting for nodes to become Ready (timeout ${TIMEOUT_SECONDS}s)"
end=$((SECONDS + TIMEOUT_SECONDS))
ready=false

while (( SECONDS < end )); do
  not_ready="$(kubectl get nodes --no-headers 2>/dev/null | awk '$2 != "Ready" {print}' || true)"
  node_count="$(kubectl get nodes --no-headers 2>/dev/null | wc -l | tr -d ' ')"

  if [[ "${node_count}" -gt 0 && -z "${not_ready}" ]]; then
    ready=true
    break
  fi
  sleep 10
done

if [[ "${ready}" != "true" ]]; then
  echo "Nodes did not become Ready within ${TIMEOUT_SECONDS}s"
  kubectl get nodes -o wide || true
  exit 1
fi

echo "==> Checking system pods"
kubectl get pods -n kube-system

failed="$(kubectl get pods -n kube-system --field-selector=status.phase!=Running,status.phase!=Succeeded --no-headers 2>/dev/null | grep -v '^$' || true)"
if [[ -n "${failed}" ]]; then
  echo "Some kube-system pods are not healthy:"
  echo "${failed}"
  exit 1
fi

echo "==> Cluster validation passed for ${CLUSTER_NAME}"
