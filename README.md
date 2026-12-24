# LearnPacker

A hands-on learning repository for HashiCorp Packer.

This repository documents my practical learning journey with Packer, starting with building custom machine images on Microsoft Azure.

## Project 1: Ubuntu 24.04 Golden Image

In this project, I used HashiCorp Packer to create a custom Ubuntu 24.04 LTS image on Azure.

The process starts with an existing Ubuntu base image. Packer creates a temporary Azure VM, connects through SSH, and runs a Bash provisioning script to install Nginx, Git, curl, and jq.

After verifying the installed tools, Packer generalizes the VM and captures it as an Azure Managed Image.

### Tools and technologies

- HashiCorp Packer
- Microsoft Azure
- Azure CLI
- Ubuntu 24.04 LTS
- Bash
- Nginx

### Project structure

```text
LearnPacker/
├── packer/
│   ├── plugins.pkr.hcl
│   ├── variables.pkr.hcl
│   ├── source.pkr.hcl
│   ├── build.pkr.hcl
│   └── lab.pkrvars.example.hcl
├── scripts/
│   └── install-tools.sh
├── docs/
├── .gitignore
└── README.md
