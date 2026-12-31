# Changelog

Newest first. Dates are when the change landed on main.

## 2026-12

- Dec 31: Added a `scale_gpu_down_command` output next to the scale-up one, so turning the GPU nodes back off is one copy and paste. Checked with terraform validate in CI only, since nothing is applied.
- Dec 28: `name` is now checked on `plan`. It must be 1 to 100 letters, numbers, hyphens or underscores and start with a letter or number, which is what EKS takes for a cluster name. A bad name now fails right away instead of at the EKS API.
- Dec 24: `system_instance_types` and `gpu_instance_types` can't be an empty list any more. An empty list now fails on `plan` with a clear message instead of at the EKS API.
- Dec 24: `vpc_cidr` is now checked on `plan`. It must be a valid CIDR with a prefix from /16 to /20, because the private and public subnets are cut from it and a smaller block leaves them too small.
- Dec 22: `gpu_max_size` must be at least 1 and `gpu_desired_size` can't be negative. Both now fail on `plan` with a clear message instead of at the EKS API.
- Dec 20: `kubernetes_version` is now checked on `plan`. It must look like `1.35` (major.minor); a value with a patch number, like `1.35.1`, fails right away instead of at the EKS API.
- Dec 17: `plan` now stops early with a clear message when `gpu_desired_size` is bigger than `gpu_max_size`, instead of waiting for EKS to reject it. A validation that reads another variable needs Terraform 1.9, so `required_version` went from 1.6.0 to 1.9.0 (CI already runs 1.16.7).
- Dec 13: tflint now also fails on a variable or output with no description and on names that aren't snake_case. The recommended preset leaves those three rules off.
- Dec 10: CI now checks the GPU test pod with kubeconform v0.8.0 (was v0.6.7), the same version the canary repo uses.
- Dec 6: `k8s/gpu-test.yaml` now uses the `nvidia/cuda:12.9.2-base-ubuntu22.04` image (was 12.4.1). Still CUDA 12, so it matches the driver on the GPU nodes the same way; not run on a real GPU node, like the rest of the stack.
- Dec 4: The README's Cost section now shows what the idle pieces cost per hour and per month, from us-east-2 list prices. These are estimates, not a bill from a real run.
- Dec 2: The README now installs NVIDIA device plugin v0.20.2 (was v0.17.0). The manifest path and its GPU toleration are the same; not tried on a real cluster, like the rest of the stack.

## 2026-11

- Nov 30: The `scale_gpu_up_command` output now fills in the real GPU node group name instead of a placeholder. Checked with terraform validate in CI only, since nothing is applied.
- Nov 23: Added `backend.tf.example`, an S3 backend with state locking that stays off unless you copy it.
- Nov 18: README got an "If something doesn't work" section.
- Nov 14: README got a "What I'd do next" section.
- Nov 11: README got a small diagram of what the stack builds.
- Nov 10: README got a CI status badge.
- Nov 6: CI now uses terraform-linters/setup-tflint v6 (tflint itself stays on v0.53.0).
- Nov 5: CI now uses hashicorp/setup-terraform v4.
- Nov 3: CI now uses actions/checkout v7.

## 2026-10

- Oct 31: Dependabot now watches the GitHub Actions and Terraform provider versions.
- Oct 30: CI runs Terraform 1.16.7 instead of 1.9.8.
- Oct 26: The default Kubernetes version moved from 1.31 to 1.35, so it stays in standard support.
- Oct 15: Trivy cleaned up: it scans before `terraform init` so downloaded modules are left out, and the findings that are on purpose (including the default network ACL) are ignored in `.trivyignore`, each with a reason. The test pod was hardened.
- Oct 15: First version: EKS cluster with a GPU node group that starts at zero, validated and scanned in CI. Never applied to a real account.
