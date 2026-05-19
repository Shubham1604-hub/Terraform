terraform {
  required_version = ">= 1.5.7"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.110.0, < 4.0.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.27"
    }
    kubectl = {
      source  = "alekc/kubectl"
      version = "~> 2.0"
    }
  }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}




provider "kubernetes" {
  host                   = try(module.aks.host, "https://127.0.0.1")
  client_certificate     = try(base64decode(module.aks.client_certificate), "")
  client_key             = try(base64decode(module.aks.client_key), "")
  cluster_ca_certificate = try(base64decode(module.aks.cluster_ca_certificate), "")
}

provider "kubectl" {
  host                   = try(module.aks.host, "https://127.0.0.1")
  client_certificate     = try(base64decode(module.aks.client_certificate), "")
  client_key             = try(base64decode(module.aks.client_key), "")
  cluster_ca_certificate = try(base64decode(module.aks.cluster_ca_certificate), "")
  load_config_file       = false
  apply_retry_count      = 15
}