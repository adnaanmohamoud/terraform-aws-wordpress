# Terraform AWS WordPress Deployment

This project demonstrates how to deploy a **WordPress website on an EC2 instance using Terraform on AWS**.  
All infrastructure is provisioned as code (IaC), including networking, security, and bootstrapping WordPress automatically.

---

## 📌 Project Overview

This Terraform project creates the following AWS resources:

- Custom VPC
- Public and private subnets
- Internet Gateway
- Route tables & associations
- Security group (HTTP/SSH)
- EC2 instance (WordPress host)
- Bootstrap script using user data (cloud-init)

WordPress is automatically installed and configured when the EC2 instance launches.

---

## 🛠 Technologies Used

- Terraform
- AWS EC2
- Amazon VPC
- Apache / PHP / MySQL client
- WordPress
- Cloud-init (user data)

---

## 🧠 What I Learned

Through this project, I learned:

How to write modular Terraform code

How VPC networking works in AWS

How to use user_data for bootstrapping

Basic cloud security configuration

How to troubleshoot EC2 deployments

---

## 💡 Future Improvements

Add RDS for database instead of local MySQL

Add an Application Load Balancer

Use Auto Scaling Group

Add HTTPS with ACM + Route 53

---

## ✍️ Author

Built by: Adnaan Mohamoud!!!