terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}

provider "null" {}

resource "null_resource" "k3d_cluster" {
  provisioner "local-exec" {
    command = <<EOT
      if ! k3d cluster list | grep -q aula-devops; then
        k3d cluster create aula-devops --agents 1 --no-lb
      else
        echo "Cluster aula-devops ja existe"
      fi
    EOT
  }

  provisioner "local-exec" {
    when    = destroy
    command = "k3d cluster delete aula-devops || true"
  }
}
