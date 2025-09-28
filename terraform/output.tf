output "master_public_ips" {
  description = "Public IPs of master nodes"
  value       = [for m in aws_instance.masters : m.public_ip]
}

output "worker_public_ips" {
  description = "Public IPs of worker nodes"
  value       = [for w in aws_instance.workers : w.public_ip]
}

output "ssh_private_key" {
  description = "SSH private key file for cluster access"
  value       = local_file.private_key.filename
}
