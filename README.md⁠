# AWS DevSecOps CI/CD Pipeline

A production-ready, automated Infrastructure as Code (IaC) and Continuous Integration/Continuous Deployment (CI/CD) framework. This project provisions modular AWS cloud infrastructure using Terraform and deploys a containerized multi-tier application via a dynamic Jenkins automation pipeline.

---

## 🏗️ Repository Architecture

The project is structured into distinct, isolated layers to decouple infrastructure configuration, pipeline logic, and core application code:

```text
aws-devsecops-pipeline/
├── .gitignore               # Multi-tier security exclusion rules
├── README.md                # Project documentation
├── Jenkins/
│   └── Jenkinsfile          # Dynamic Groovy CI/CD pipeline automation
├── terraform/
│   ├── main.tf              # AWS resource declarations (EC2, SG, EIP)
│   ├── variables.tf         # Abstract system variables
│   └── outputs.tf           # Runtime connection endpoints
└── app/
    ├── frontend/
    │   └── index.html       # Static Nginx web client
    └── backend/
        ├── Dockerfile       # Multi-stage production build configuration
        ├── package.json     # Node.js manifest & dependencies
        └── server.js        # Express application API & Health Engine
