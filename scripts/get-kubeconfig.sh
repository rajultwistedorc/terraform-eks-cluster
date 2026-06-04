#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${CLUSTER_NAME:-}"
AWS_REGION="${AWS_REGION:-us-east-1}"
KUBECONFIG_PATH="${KUBECONFIG_PATH:-${HOME}/.kube/config}"

usage() {
  echo "Usage: CLUSTER_NAME=<name> [AWS_REGION=<region>] $0"
  exit 1
}

[[ -n "${CLUSTER_NAME}" ]] || usage

command -v aws >/dev/null 2>&1 || { echo "aws CLI is required"; exit 1; }

mkdir -p "$(dirname "${KUBECONFIG_PATH}")"

export KUBECONFIG="${KUBECONFIG_PATH}"

aws eks update-kubeconfig \
  --region "${AWS_REGION}" \
  --name "${CLUSTER_NAME}" \
  --alias "${CLUSTER_NAME}"

echo "Kubeconfig updated for cluster '${CLUSTER_NAME}' in ${AWS_REGION}"
kubectl config use-context "${CLUSTER_NAME}" 2>/dev/null || true
kubectl cluster-info
