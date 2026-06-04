.PHONY: init fmt validate plan apply destroy kubeconfig validate-cluster clean

TF_VARS ?= terraform.tfvars
CLUSTER_NAME ?= $(shell grep -E '^cluster_name' $(TF_VARS) 2>/dev/null | cut -d'"' -f2)
AWS_REGION ?= $(shell grep -E '^aws_region' $(TF_VARS) 2>/dev/null | cut -d'"' -f2 || echo us-east-1)

init:
	terraform init

fmt:
	terraform fmt -recursive

validate: init
	terraform validate

plan: init
	terraform plan -var-file=$(TF_VARS) -out=tfplan

apply: init
	terraform apply -var-file=$(TF_VARS)

apply-plan:
	terraform apply tfplan

destroy: init
	terraform destroy -var-file=$(TF_VARS)

kubeconfig:
	CLUSTER_NAME=$(CLUSTER_NAME) AWS_REGION=$(AWS_REGION) bash scripts/get-kubeconfig.sh

validate-cluster: kubeconfig
	CLUSTER_NAME=$(CLUSTER_NAME) AWS_REGION=$(AWS_REGION) bash scripts/validate-cluster.sh

clean:
	rm -rf .terraform tfplan terraform.tfstate terraform.tfstate.backup crash.log
