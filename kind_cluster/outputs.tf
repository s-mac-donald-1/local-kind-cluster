output "cluster" {
  description = "Full info of the cluster"
  value       = kind_cluster.default
}

output "cluster_name" {
  description = "Name of the kind cluster."
  value       = kind_cluster.default.name
}

output "kubeconfig_path" {
  description = "Path to the kubeconfig file for the cluster."
  value       = kind_cluster.default.kubeconfig_path
}

