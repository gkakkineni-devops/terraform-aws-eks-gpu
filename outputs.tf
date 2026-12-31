output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "kubeconfig_command" {
  description = "Run this to point kubectl at the cluster"
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks.cluster_name}"
}

output "scale_gpu_up_command" {
  description = "Turns one GPU node on, using the real node group name"
  value       = "aws eks update-nodegroup-config --region ${var.region} --cluster-name ${module.eks.cluster_name} --nodegroup-name ${element(split(":", module.eks.eks_managed_node_groups["gpu"].node_group_id), 1)} --scaling-config minSize=0,maxSize=${var.gpu_max_size},desiredSize=1"
}

output "scale_gpu_down_command" {
  description = "Turns the GPU nodes back off so the group costs nothing again"
  value       = "aws eks update-nodegroup-config --region ${var.region} --cluster-name ${module.eks.cluster_name} --nodegroup-name ${element(split(":", module.eks.eks_managed_node_groups["gpu"].node_group_id), 1)} --scaling-config minSize=0,maxSize=${var.gpu_max_size},desiredSize=0"
}
