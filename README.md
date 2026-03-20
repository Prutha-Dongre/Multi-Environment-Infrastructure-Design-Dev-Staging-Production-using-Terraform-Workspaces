# Multi-Environment Infrastructure using Terraform (Dev, Staging, Production)


This project demonstrates how to design and deploy a **multi-environment AWS infrastructure** using **Terraform**.
The goal is to create separate environments for **Development, Staging, and Production** while using a **single reusable codebase**.

---
## ➤ Architecture Diagram
![achitecture](./pictures/architecture_diagram.png)
Terraform reads the root configuration, takes input variables from tfvars, calls reusable modules, creates resources in AWS, and stores the state in S3 backend while using workspaces to manage different environments.

---

## ➤ Objectives

* Create isolated environments: **Dev, Staging, Production**
* Use **Terraform modules** for reusable infrastructure
* Manage environments using **Terraform workspaces**
* Store Terraform state remotely using **AWS S3 backend**

---

# ➤ Technologies Used

* Terraform
* AWS (EC2, VPC, S3, Security Groups)
* Terraform Workspaces
* Remote Backend (S3)

---

# ➤ Project Structure

```
proj-1/
│
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── security_group/
│   └── s3/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── backend.tf
```

---

# ➤ Modular Terraform Code

The project uses **Terraform modules** to organize infrastructure:

* **VPC Module** → Creates VPC and subnet
* **EC2 Module** → Launches EC2 instance
* **Security Group Module** → Defines access rules
* **S3 Module** → Creates storage bucket

This improves:

* Code reusability
* Maintainability
* Clean project structure

---

# ➤ Workspace Strategy

Terraform workspaces are used to manage multiple environments.

### Commands:

```
terraform workspace new dev
terraform workspace new staging
terraform workspace new prod

terraform workspace list
terraform workspace select dev
```

Each workspace represents a separate environment.

![workspace](./pictures/workspace.png)

---

# ➤ Environment Isolation Logic

* Same Terraform code is used for all environments
* Different configurations are passed using **tfvars files**

### Example:

| Environment | Instance Type |
| ----------- | ------------- |
| Dev         | t3.micro      |
| Staging     | t3.small      |
| Production  | c7i-flex.large      |

This ensures:

* Cost efficiency in Dev
* Realistic testing in Staging
* High performance in Production

---

# ➤ Remote Backend Setup (S3)

Terraform state is stored in an **S3 bucket** to ensure:

* Centralized state management
* Safe storage
* Team collaboration support

### Backend Configuration:

```
terraform {
  backend "s3" {
    bucket = "proj-1-backend"
    key    = "multi-env/terraform.tfstate"
    region = "us-east-1"
  }
}
```

---

# ➤ Screenshots of Environments

Screenshots include:

* EC2 instance 
![ec2](./pictures/ec2.png)
* VPC
![vpc](./pictures/vpc.png)
* Security Group
![sg](./pictures/sg.png)
* S3 bucket
![s3](./pictures/s3.png)


### Dev Environment
- small setup for dev

### Staging Environment

* Same infrastructure with different configuration

### Production Environment

* Enhanced setup for production use


---

# ➤ Deployment Steps

1. Initialize Terraform:

```
terraform init
```

![init](./pictures/init.png)

2. Select environment:

```
terraform workspace select dev
```

3. Plan:

```
terraform plan -var-file=environments/dev/terraform.tfvars
```

![dev](./pictures/dev%20workspace.png)

4. Apply:

```
terraform apply -var-file=environments/dev/terraform.tfvars
```

#### *The terraform apply command provisions infrastructure, and the -var-file option allows passing environment-specific configurations, enabling reuse of the same code across multiple environments.*
⚠️ Important Note
<br>If you DON’T use -var-file:
- Terraform will ask inputs manually

- Or may fail

![apply dev](./pictures/apply%20dev.png)

---

# ➤ Destroy Resources (Important)

To avoid AWS charges:

```
terraform destroy -var-file=environments/dev/terraform.tfvars
```

![destroy dev](./pictures/destroy%20dev.png)


## Same steps plan, apply destroy for stagging and prod env 

---

# ➤ Key Learnings

* Infrastructure as Code using Terraform
* Modular design using Terraform modules
* Managing multiple environments using workspaces
* Handling real-world errors and debugging
* AWS resource provisioning

---

# ➤ Conclusion

This project demonstrates a **real-world DevOps approach** to managing infrastructure across multiple environments using a **single Terraform codebase**.

---
