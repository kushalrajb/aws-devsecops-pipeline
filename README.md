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

* **Infrastructure as Code (IaC):** Modular declarations via Terraform utilizing high-performance, cost-efficient gp3 storage volume configurations.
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
git clone https://github.com/kushalrajb/aws-devsecops-pipeline.git
cd aws-devsecops-pipeline/terraform
```

### Step 2: Initialize and Deploy Infrastructure
Execute the Terraform workflow to deploy the target infrastructure. Pass your custom runtime arguments securely inline:

```bash
# Initialize the backend provider modules
terraform init

# Generate an execution plan to verify structural updates
terraform plan -var="aws_region=<YOUR_REGION>" -var="ami_id=<YOUR_AMI>" -var="key_name=<YOUR_KEY_PAIR>"

# Provision resources to live cloud account
terraform apply -var="aws_region=<YOUR_REGION>" -var="ami_id=<YOUR_AMI>" -var="key_name=<YOUR_KEY_PAIR>" --auto-approve
```

### Step 3: Access the Automation Control Panels
Once completed, the terminal will print your environment endpoints directly from `outputs.tf`:

| Resource Endpoint | Access Address | Purpose |
| :--- | :--- | :--- |
| **Jenkins Dashboard** | http://<INSTANCE_IP>:8080 | Pipeline management and automation orchestration |
| **Production Application** | http://<INSTANCE_IP>:5000 | Back-end API entry point |
| **User Interface** | http://<INSTANCE_IP>:80 | Frontend web layer client view |

### Step 4: Configure the Jenkins Pipeline
1. Navigate to the Jenkins Dashboard web console.
2. Initialize a new **Pipeline** project named `aws-devsecops-pipeline`.
3. Under the **Pipeline Definition**, select **Pipeline script from SCM**.
4. Set SCM to **Git**, paste your repository URL (`https://github.com/kushalrajb/aws-devsecops-pipeline.git`), and assign the branch parameter to `*/main`.
5. Update the script path to target your directory layout precisely: `Jenkins/Jenkinsfile`.
6. Save and execute **Build Now**.

---

## 🔒 Security Posture & Standards

* **Network Isolation:** Outbound configurations are locked down explicitly to baseline resource updates; standard ingress endpoints filter strictly to web dependencies (22, 80, 8080, 5000).
* **Local Secret Governance:** No IAM Access Keys, Secret Tokens, or individual private signatures (`.pem`) are stored inside this repository, adhering to strict DevSecOps production-readiness matrices.
