locals {
  disable_default_cni = var.cni != "kindnet"
  kube_proxy_mode     = var.cni == "cilium" ? "none" : var.kube_proxy_mode
}

resource "random_pet" "cluster_pet" {}
resource "kind_cluster" "default" {
  name            = random_pet.cluster_pet.id
  kubeconfig_path = pathexpand(var.kubeconfig_path)
  wait_for_ready  = true
  node_image      = var.node_image

  kind_config {
    kind        = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"

    networking {
      ip_family          = "ipv4"
      api_server_address = "127.0.0.1"     # "::1" when ip_family = "ipv6"
      # api_server_port  = <random free port when unset>
      pod_subnet         = var.pod_subnet # ipv6: "fd00:10:244::/56"
      service_subnet     = var.service_subnet  # ipv6: "fd00:10:96::/112"
      kube_proxy_mode    = local.kube_proxy_mode
      disable_default_cni = local.disable_default_cni          # false = kind installs its own CNI (kindnet)
      # dns_search       = <not set by default>
    }

    dynamic "node" {
      for_each = range(var.control_plane_count)
      content {
        role = "control-plane"

      }
    }
    dynamic "node" {
      for_each = range(var.control_plane_count)
      content {
        role = "control-plane"
      }
    }

    dynamic "node" {
      for_each = range(var.worker_count)
      content {
        role = "worker"
      }
    }
  }
}