# terraform-multicloud-lab

A personal infrastructure lab for building and validating Terraform patterns across Azure, AWS, and GCP — focused on identity, security baselines, and AI-ready cloud architecture.

This lab runs entirely on free tier resources. Nothing deployed here touches production or government environments. It exists to build confidence, repeatability, and cross-cloud fluency in preparation for enterprise-scale Terraform migrations.

> **My foundation is Azure. My trajectory is multi-cloud and AI-driven infrastructure.**

---

## What This Lab Covers

| Topic | Focus |
|---|---|
| **Infrastructure as Code** | Terraform-driven, repeatable deployments across all three clouds |
| **Identity & Access** | Cloud-native IAM patterns — Azure AD, AWS IAM, GCP IAM |
| **Networking** | VNet/VPC fundamentals, segmentation, and security controls |
| **Security Baselines** | Consistent security posture across cloud providers |
| **AI-Ready Infrastructure** | Laying the groundwork for AI workload integration |

---

## Repo Structure

```
terraform-multicloud-lab/
├── azure/               # Azure commercial lab (Free Tier)
│   ├── providers.tf     # AzureRM provider configuration
│   ├── main.tf          # Core resources
│   ├── variables.tf     # Input variables
│   └── outputs.tf       # Output values
├── aws/                 # AWS lab (Free Tier)
│   ├── providers.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── gcp/                 # GCP lab (Free Tier)
│   ├── providers.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
└── modules/             # Reusable Terraform modules (cross-cloud patterns)
```

---

## Cloud Status

| Cloud | Status | Focus |
|---|---|---|
| ☁️ **Azure** | 🟡 In Progress | Resource groups, networking, storage, identity |
| 🟠 **AWS** | 🔜 Coming Soon | VPC, S3, IAM roles |
| 🟢 **GCP** | 🔜 Coming Soon | Projects, VPC, Cloud Storage, IAM |

---

## Naming Convention

All resources follow a consistent naming pattern across clouds:

```
bkr-lab-<cloud>-<resource-type>-<descriptor>

Examples:
bkr-lab-az-rg-core          → Azure Resource Group
bkr-lab-az-vnet-main        → Azure Virtual Network
bkr-lab-az-st-tfstate       → Azure Storage Account (Terraform state)
bkr-lab-aws-vpc-main        → AWS VPC
bkr-lab-gcp-vpc-main        → GCP VPC
```

---

## Terraform Workflow

The same workflow applies regardless of cloud — that's the power of Terraform:

```bash
# Navigate to the cloud folder
cd azure   # or aws / gcp

# Initialize — downloads the provider
terraform init

# Preview what will be deployed
terraform plan

# Deploy resources
terraform apply

# Tear down when done
terraform destroy
```

---

## State Management

Terraform state is stored remotely in an **Azure Storage Account** rather than locally. This mirrors enterprise best practices and ensures state is never lost or accidentally committed to source control.

```
Storage Account:  bkr-lab-az-st-tfstate
Container:        tfstate
Region:           eastus
```

---

## Security Practices

- ✅ `.gitignore` excludes all `.tfstate`, `.tfvars`, and `.terraform/` files
- ✅ Credentials stored as environment variables — never hardcoded
- ✅ Service Principal used for Azure authentication (not personal account)
- ✅ Free tier resources only — no production data, no sensitive workloads
- ✅ Resources destroyed after each lab session to stay within free tier limits

---

## Prerequisites

| Tool | Purpose |
|---|---|
| [Terraform](https://developer.hashicorp.com/terraform/install) | Infrastructure as Code engine |
| [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) | Azure authentication |
| [VS Code](https://code.visualstudio.com/) | Editor with HashiCorp Terraform extension |
| [Git](https://git-scm.com/) | Version control |
| [Chocolatey](https://chocolatey.org/) | Windows package manager (used to install above tools) |

---

## About This Lab

I'm a seasoned Azure Government Cloud Administrator supporting U.S. Army TRADOC operations. This lab represents my deliberate expansion beyond administration into infrastructure engineering — building cross-cloud fluency, IaC confidence, and AI-ready architecture patterns in a safe, cost-free environment.

The patterns practiced here directly inform real-world enterprise Terraform migrations in secure government cloud environments.

---

## Roadmap

- [x] Repo structure and naming convention
- [x] .gitignore and security baseline
- [ ] Azure — core networking and storage
- [ ] Azure — Service Principal and remote state
- [ ] Azure — identity and IAM patterns
- [ ] AWS — free tier account and VPC baseline
- [ ] AWS — IAM roles and S3
- [ ] GCP — free tier account and project baseline
- [ ] GCP — IAM and Cloud Storage
- [ ] Modules — reusable cross-cloud patterns
- [ ] AI infrastructure exploration

---

*Built and maintained by [Shawn Baecker](https://github.com/shawnbaecker) | Azure Cloud Administrator | Secret Clearance*
