variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "source_ami" {
  type    = string
  default = "ami-0360c520857e3138f"
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "ssh_username" {
  type    = string
  default = "ubuntu"
}

source "amazon-ebs" "worker" {
  region        = var.aws_region
  source_ami    = var.source_ami
  instance_type = var.instance_type
  ssh_username  = var.ssh_username
  ami_name      = "k8s-worker-{{timestamp}}"
}

build {
  sources = ["source.amazon-ebs.worker"]

  provisioner "ansible" {
    playbook_file   = "../ansible/bake-ami.yml"
    extra_arguments = ["--extra-vars", "k8s_role=worker"]
  }
}
