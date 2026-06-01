# AWS DevSecOps CI/CD Pipeline

A production-ready, automated Infrastructure as Code (IaC) and Continuous Integration/Continuous Deployment (CI/CD) framework. This project provisions modular AWS cloud infrastructure using Terraform and deploys a containerized multi-tier application via a dynamic Jenkins automation pipeline.

---

## 🏗️ Repository Architecture

* 📁 **aws-devsecops-pipeline/** (Root)
  * 📁 **Jenkins/**
    * 📄 `Jenkinsfile` — Dynamic Groovy CI/CD pipeline automation
  * 📁 **terraform/**
    * 📄 `main.tf` — AWS resource declarations (EC2, SG, EIP)
    * 📄 `variables.tf` — Abstract system variables
    * 📄 `outputs.tf` — Runtime connection endpoints
  * 📁 **app/**
    * 📁 **frontend/**
      * 📄 `index.html` — Static Nginx web client
    * 📁 **backend/**
      * 📄 `Dockerfile` — Multi-stage production build configuration
      * 📄 `package.json` — Node.js manifest & dependencies
      * 📄 `server.js` — Express application API & Health Engine
  * 📄 `.gitignore` — Multi-tier security exclusion rules
  * 📄 `README.md` — Project documentation

---

## 🚀 Key Features

* **Infrastructure as Code (IaC):** Modular declarations via Terraform utilizing high-performance, cost-efficient `gp3` storage volume configurations.
* **Security-First Blueprint:** Isolated access protocols restricting clear-text credentials; environment-driven configuration prevents deployment leakage.
* **Decoupled Automation Engine:** Groovy-driven `Jenkinsfile` utilizes dynamic global environment states (`${WORKSPACE}`) to ensure execution flexibility across unique deployment nodes.
* **Multi-Container Microservices:** Isolated execution layers processing back-end workflows inside lightweight Docker engines behind an Nginx structural proxy layer.

---

## 🛠️ Prerequisites

Before executing the deployment, ensure the following tools are configured on your local control node:
* **Terraform** (v1.0.0+)
* **AWS CLI** initialized via `aws configure`
* An active **AWS Key Pair** for instance SSH validation

---

## 🚀 Deployment Instructions

### Step 1: Clone the Repository
```bash
git clone [https://github.com/kushalrajb/aws-devsecops-pipeline.git](https://github.com/kushalrajb/aws-devsecops-pipeline.git)
cd aws-devsecops-pipeline/terraform
