# **Kubernetes Cluster on AWS: End-to-End Setup with Packer, Terraform, and Ansible**

The goal of this setup is to **automate VM preparation** and avoid repetitive manual configuration.
Instead of booting plain EC2 instances and then installing packages manually, we use **Packer** to create **custom AMIs**. These AMIs are built with the same Ansible playbooks and shell scripts we would otherwise run after provisioning.

By using custom images, each VM comes pre-installed with all the required software, dependencies, and configurations. This significantly reduces setup time and proves especially valuable in **disaster recovery (DR) scenarios**, where **fast recovery and rapid boot times** are critical.

---

## **1. Build Custom Images with Packer**

Run the following commands to build AMIs for master and worker nodes:

```bash
cd packer

# Build master image
packer init master.pkr.hcl
packer build master.pkr.hcl

# Build worker image
packer init worker.pkr.hcl
packer build worker.pkr.hcl
```

Once complete, your custom AMIs will be available in AWS (or whichever provider you configure in Packer).
Update the **AMI IDs** in the Terraform `.tfvars` file before moving on.

---

## **2. Provision Infrastructure with Terraform**

Make sure the new AMI IDs are referenced in your Terraform configuration:

```bash
cd terraform

terraform init
terraform plan
terraform apply
```

After applying, Terraform will output the instance IP addresses.
Use these IPs to update the **`inventory.ini`** file in the Ansible directory, along with the correct SSH credentials.

---

## **3. Configure the Cluster with Ansible**

With your inventory updated, run the Ansible playbooks to initialize the cluster and join worker nodes:

```bash
cd ansible

# Initialize the Kubernetes cluster on the master node
ansible-playbook -i inventory.ini init-cluster.yaml

# Join worker nodes to the cluster
ansible-playbook -i inventory.ini join-worker.yaml
```

---

## ✅ Result

Your **Kubernetes cluster is now fully up and running** on AWS, provisioned with **Packer-built images**, deployed with **Terraform**, and configured through **Ansible** — ready for workloads.

---
