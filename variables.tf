variable "region" { default = "ap-south-1" }
variable "project" { default = "devops" }
variable "k8s_version" { default = "1.35" }
variable "my_ip_cidrs" { type = list(string) }
variable "key_name" { description = "Existing EC2 key pair name" }
