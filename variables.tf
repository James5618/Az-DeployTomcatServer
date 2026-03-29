variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
}

variable "create_resource_group" {
  description = "Whether Terraform should create the resource group (false uses an existing RG)"
  type        = bool
  default     = false
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID (set for service principal auth, leave null for az login)"
  type        = string
  default     = null
}

variable "client_id" {
  description = "Azure service principal client ID (leave null for az login)"
  type        = string
  default     = null
}

variable "client_secret" {
  description = "Azure service principal client secret (leave null for az login)"
  type        = string
  default     = null
  sensitive   = true
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "East US"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "tomcat-webapp-vm"
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed for SSH access"
  type        = string
  default     = "0.0.0.0/0"
}

variable "tomcat_version" {
  description = "Major version of Apache Tomcat to install"
  type        = string
  default     = "9"
}

variable "java_package" {
  description = "Java JDK package to install"
  type        = string
  default     = "java-21-openjdk"
}

variable "enable_postgres_integration" {
  description = "Enable PostgreSQL integration setup for Tomcat"
  type        = bool
  default     = false
}

variable "postgres_host" {
  description = "PostgreSQL server hostname or IP"
  type        = string
  default     = ""
}

variable "postgres_port" {
  description = "PostgreSQL server port"
  type        = number
  default     = 5432
}

variable "postgres_database" {
  description = "PostgreSQL database name"
  type        = string
  default     = ""
}

variable "postgres_username" {
  description = "PostgreSQL username"
  type        = string
  default     = ""
}

variable "postgres_password" {
  description = "PostgreSQL password"
  type        = string
  default     = ""
  sensitive   = true
}

variable "postgres_sslmode" {
  description = "PostgreSQL SSL mode (disable, allow, prefer, require, verify-ca, verify-full)"
  type        = string
  default     = "require"
}

variable "postgres_jdbc_version" {
  description = "PostgreSQL JDBC driver version"
  type        = string
  default     = "42.7.4"
}

variable "enable_oracle_integration" {
  description = "Enable Oracle integration setup for Tomcat"
  type        = bool
  default     = false
}

variable "oracle_host" {
  description = "Oracle database server hostname or IP"
  type        = string
  default     = ""
}

variable "oracle_port" {
  description = "Oracle database server port"
  type        = number
  default     = 1521
}

variable "oracle_service_name" {
  description = "Oracle database service name"
  type        = string
  default     = ""
}

variable "oracle_username" {
  description = "Oracle database username"
  type        = string
  default     = ""
}

variable "oracle_password" {
  description = "Oracle database password"
  type        = string
  default     = ""
  sensitive   = true
}

variable "oracle_jdbc_version" {
  description = "Oracle JDBC driver version"
  type        = string
  default     = "23.4.0.24.05"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "Development"
    Application = "Tomcat-WebApp"
  }
}
