# 🚀 Terraform AWS VPC + EC2 + Application Load Balancer

This project provisions a complete AWS infrastructure using Terraform, including:

* Custom VPC
* Public & Private Subnets
* Internet Gateway & Route Tables
* Security Groups
* EC2 Instance with Nginx
* Application Load Balancer (ALB)
* Target Group & Health Checks

---

## 📌 Architecture Overview

```
User → ALB → EC2 (Nginx)
```

* ALB distributes traffic
* EC2 serves a simple Nginx web page
* Private subnets reserved for future database layer

---

## 🛠️ Tech Stack

* Terraform (>= 1.5)
* AWS Provider (~> 6.5)
* Ubuntu EC2 (Nginx Web Server)

---

## 📂 Project Structure

```
.
├── provider.tf        # Provider configuration
├── variables.tf       # Input variables
├── terraform.tfvars   # Variable values
├── vpc.tf             # VPC, subnets, routing
├── security.tf        # Security groups
├── ec2.tf             # EC2 instance + Nginx setup
├── loadbalancer.tf    # ALB, target group, listener
├── outputs.tf         # Outputs (IP, DNS)
```

---

## ⚙️ How to Use

### 1️⃣ Initialize Terraform

```bash
terraform init
```

### 2️⃣ Validate Configuration

```bash
terraform validate
```

### 3️⃣ Plan Infrastructure

```bash
terraform plan
```

### 4️⃣ Apply Configuration

```bash
terraform apply
```

---

## 🌐 Access Application

After deployment:

* Use ALB DNS output:

```bash
terraform output alb_dns
```

* Open in browser:

```
http://<alb_dns>
```

You should see:

```
Hello from Terraform AWS
```

---

## 🔐 Security Design

* ALB allows HTTP (port 80) from internet
* EC2 allows traffic **only from ALB**
* SSH access enabled for debugging

---

## ❤️ Health Check

* Path: `/`
* Protocol: HTTP
* Ensures Nginx is running on EC2

---

## 🐞 Troubleshooting

### ALB Health Check Fails

* Ensure Nginx is running:

```bash
sudo systemctl status nginx
```

* Test locally:

```bash
curl localhost
```

---

### Cannot Access Website

* Check Security Groups
* Wait 2–3 minutes after deployment

---

## 📈 Future Improvements

* Add Auto Scaling Group
* Use Launch Templates
* Add HTTPS (SSL with ACM)
* Deploy app instead of static page
* Add RDS in private subnet

---

## 👨‍💻 Author

Built as part of DevOps learning using Terraform and AWS.

---

## ⭐ Notes

This project demonstrates:

* Infrastructure as Code (IaC)
* AWS networking concepts
* Load balancing and high availability basics
