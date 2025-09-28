variable "region" {
  default = "us-east-1"
}

variable "master_ami_id" {
  description = "AMI ID for Kubernetes master (from Packer)"
  type        = string
}

variable "worker_ami_id" {
  description = "AMI ID for Kubernetes worker (from Packer)"
  type        = string
}

variable "instance_type" {
  default = "t3.medium"
}


variable "master_count" {
  default = 1
}

variable "worker_count" {
  default = 2
}
