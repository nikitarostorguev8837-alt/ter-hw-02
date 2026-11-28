variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "db_cidr" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "CIDR of the database subnet"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network and web subnet name"
}

variable "vpc_db_name" {
  type        = string
  default     = "develop-db"
  description = "Database subnet name"
}

# variable "vms_ssh_root_key" {
#   type        = string
#   description = "Replaced by the common metadata variable"
# }
