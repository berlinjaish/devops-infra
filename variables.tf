variable "region" { default = "ap-south-1" }
variable "project" { default = "devops" }
variable "k8s_version" { default = "1.35" }
variable "my_ip_cidr" { description = "Your public IP, for example 49.37.10.20/32" }
variable "key_name" { description = "Existing EC2 key pair name" }
