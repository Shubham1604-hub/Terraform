variable "name_prefix" {
  description = "Prefix for naming resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

# Key Vault variables
variable "kv_sku" {
  description = "Key Vault SKU"
  type        = string
  default     = "standard"
}

# Redis variables
variable "redis_capacity" {
  description = "Redis cache capacity"
  type        = number
}

variable "redis_sku_name" {
  description = "Redis SKU name"
  type        = string
}

variable "redis_family" {
  description = "Redis family"
  type        = string
}

variable "redis_primary_key_secret_name" {
  description = "Name of the secret for Redis primary key in Key Vault"
  type        = string
}

variable "redis_hostname_secret_name" {
  description = "Name of the secret for Redis hostname in Key Vault"
  type        = string
}

variable "redis_port" {
  description = "Redis port number"
  type        = string
  default     = "6380"
}

variable "redis_ssl_mode" {
  description = "Redis SSL mode"
  type        = string
  default     = "True"
}

# ACR variables
variable "acr_sku" {
  description = "Azure Container Registry SKU"
  type        = string
  default     = "Basic"
}

variable "repo_url" {
  description = "GitHub repository URL for container build"
  type        = string
}

variable "git_pat" {
  description = "GitHub Personal Access Token for ACR to access the repository"
  type        = string
  sensitive   = true
}

variable "docker_image_name" {
  description = "Docker image name"
  type        = string
}

# ACI variables
variable "aci_sku" {
  description = "Azure Container Instance SKU"
  type        = string
  default     = "Standard"
}

variable "aci_ip_type" {
  description = "Azure Container Instance IP address type"
  type        = string
  default     = "Public"
}

variable "aci_os_type" {
  description = "Azure Container Instance OS type"
  type        = string
  default     = "Linux"
}

variable "aci_cpu" {
  description = "CPU cores for Azure Container Instance"
  type        = string
  default     = "0.5"
}

variable "aci_memory" {
  description = "Memory in GB for Azure Container Instance"
  type        = string
  default     = "1.5"
}

variable "aci_dns_label" {
  description = "DNS label for Azure Container Instance"
  type        = string
}

variable "application_port" {
  description = "Application port number"
  type        = number
  default     = 8080
}

# AKS variables
variable "node_pool_name" {
  description = "AKS node pool name"
  type        = string
  default     = "system"
}

variable "node_count" {
  description = "Number of nodes in the AKS cluster"
  type        = number
  default     = 1
}

variable "node_vm_size" {
  description = "VM size for AKS nodes"
  type        = string
  default     = "Standard_D2ads_v6"
}

variable "os_disk_type" {
  description = "OS disk type for AKS nodes"
  type        = string
  default     = "Ephemeral"
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB for AKS nodes"
  type        = number
  default     = 50
}
