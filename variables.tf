variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "europe-west3" # Аналог eu-central-1
}

variable "variant" {
  type    = string
  default = "17"
}

variable "vpc_cidr" {
  type    = string
  default = "10.17.0.0/16"
}

variable "web_port" {
  type    = string
  default = "8081"
}

variable "server_name" {
  type    = string
  default = "var17.local"
}

variable "doc_root" {
  type    = string
  default = "/var/www/site_17"
}