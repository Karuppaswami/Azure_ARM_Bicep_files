**Azure Infrastructure Automation (Bicep & ARM)**
**Project Overview**
This repository contains modular Bicep templates designed to automate the deployment of a standardized, secure Azure Virtual Machine environment. The project focuses on "Infrastructure as Code" (IaC) best practices to ensure repeatability and consistency across different business cases.

**Architecture Components**
The main Bicep file orchestrates the deployment of the following resources:
**Compute:** Azure Virtual Machine (Windows/Linux).

**Networking:**
**Virtual Network (VNET) & Subnets:** Dedicated address spaces for isolated communication.
**Network Security Group (NSG):** Security rules to filter network traffic (consistent with Banking GRC standards).
**Network Interface (NIC):** Connecting the VM to the virtual network.
**Public IP Address:** For external connectivity and management.
**Storage:** Storage Account for boot diagnostics and persistent data.

**Key Features**
**Modularity:** Resources are defined to be reusable, allowing for quick scaling and adjustment.
**Security-First Approach: **Implementation of Network Security Groups (NSGs) to ensure only authorized traffic reaches the infrastructure.
**Automated Deployment:** Reduces manual configuration effort, reflecting my experience in reducing manual activity by up to 80%.**Azure Infrastructure Deployment (ARM Templates)**

**Project Overview**

This project demonstrates the use of Azure Resource Manager (ARM) templates to deploy a standardized Virtual Machine infrastructure. By using JSON-based declarative templates, this repository ensures consistent environment provisioning, aligning with Infrastructure as Code (IaC) principles.

**Infrastructure Specifications**
The templates define a complete, production-ready environment including:

**Compute Resources:**
**Virtual Machine (VM): **Configured with specific SKUs to balance performance and cost-efficiency.

**Storage Architecture:**
**Storage Account:** Provisioned with relevant configurations for data persistence and boot diagnostics.

**Network Security & Connectivity:**
**Virtual Network (VNET) & Subnet: **Defined address spaces for secure resource isolation.
**Network Security Group (NSG):** Implemented for granular traffic control.
**NSG Security Rules:** Explicitly defined inbound and outbound rules to protect the infrastructure from unauthorized access.

**Technical Highlights**

**SKU Management:** Careful selection of resource SKUs to optimize cost and performance for real-world business cases.
**Declarative Security:** Using NSG rules to enforce strict security concepts, reflecting my experience in Banking GRC and BaFin compliance.
**Automated Lifecycle:** These templates facilitate rapid deployment, reducing the risk of manual configuration errors.
**Deployment Instructions**

**To deploy these resources via Azure CLI, use the following command:**

Bash
az deployment group create \
  --name YourDeploymentName \
  --resource-group YourResourceGroupName \
  --template-file azuredeploy.json \
  --parameters azuredeploy.parameters.json

Contact & Links
LinkedIn: linkedin.com/in/karuppaswami/ 
GitHub Repositories: github.com/Karuppaswami/
