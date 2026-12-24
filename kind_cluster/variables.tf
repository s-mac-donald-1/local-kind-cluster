variable "node_image" {
  description = "Node image (sets the Kubernetes version)."
  type        = string
  default     = "kindest/node:v1.37.0"
}

variable "control_plane_count" {
  description = "How many control plane nodes to create"
  type        = number
  default     = 1

  validation {
    condition     = var.control_plane_count > 0 && var.control_plane_count % 2 == 1
    error_message = "control_plane_count must be a positive odd number (1, 3, 5...)."
  }

}

variable "worker_count" {
  description = "How many worker nodes to create"
  type        = number
  default     = 2
}

variable "kubeconfig_path" {
  description = "Kubeconfig file to add the cluster to. The file itself is not deleted on destroy."
  type        = string
  default     = "~/.kube/config"
}

variable "cni" {
  type    = string
  default = "kindnet"
  validation {
    condition     = contains(["kindnet", "cilium", "calico", "flannel"], var.cni)
    error_message = "cni must be one of: kindnet, cilium, calico, flannel."
  }
}

variable "kube_proxy_mode" { 
  description = "Kube proxy mode to use when using default CNI"
  type        = string
  default     = "nftables"

  validation {
    condition     = contains(["iptables", "nftables"], var.kube_proxy_mode)
    error_message = "kube_proxy_mode must be one of iptables, nftables"
  }

}

variable "pod_subnet" {
  description = "Pod Subnet - ipv4"
  type        = string
  default     = "10.244.0.0/16"
}

variable "service_subnet" {
  description = "Service Subnet - ipv4"
  type        = string
  default     = "10.96.0.0/16"
}

