# LearnPacker

A hands-on learning repository for HashiCorp Packer.

This repository documents my practical learning journey with Packer, starting with building custom machine images on Microsoft Azure.

## Project 1: Ubuntu 24.04 Golden Image

In this project, I used HashiCorp Packer to create a custom Ubuntu 24.04 LTS image on Azure.

The process starts with an existing Ubuntu base image. Packer creates a temporary Azure VM and connects through SSH. Initially, I used Bash provisioning scripts to install the required packages and configure the Nginx website. Later, I integrated Ansible with Packer to manage the provisioning process using an Ansible playbook and a reusable webserver role.

The Ansible role installs Nginx, Git, curl, and jq, deploys a custom Nginx welcome page using a Jinja2 template, and verifies that the website responds successfully.

After provisioning, Packer generalizes the VM and captures it as an Azure Managed Image. I also use a manifest post-processor to record build information.

### Tools and technologies

- HashiCorp Packer
- Microsoft Azure
- Azure CLI
- Ubuntu 24.04 LTS
- Ansible
- Bash
- Nginx
- Jinja2

### Project structure

```text
LearnPacker/
|-- ansible/
|   |-- playbook.yml
|   |-- roles/
|       |-- webserver/
|           |-- defaults/
|           |   |-- main.yml
|           |-- handlers/
|           |   |-- main.yml
|           |-- tasks/
|           |   |-- main.yml
|           |-- templates/
|               |-- index.html.j2
|-- packer/
|   |-- plugins.pkr.hcl
|   |-- variables.pkr.hcl
|   |-- source.pkr.hcl
|   |-- build.pkr.hcl
|   |-- lab.pkrvars.example.hcl
|-- scripts/
|   |-- install-tools.sh
|   |-- configure-website.sh
|-- .gitignore
|-- README.md
```

### Prerequisites

- Packer installed
- Azure CLI installed
- An Azure subscription
- Appropriate permissions on the target resource group
- Ansible installed in the build environment

### Build instructions

1. Authenticate with Azure:

```bash
az login
```

2. Navigate to the Packer directory:

```bash
cd packer
```

3. Initialize Packer and install the required plugins:

```bash
packer init .
```

4. Copy the example variables file and update its values:

```bash
cp lab.pkrvars.example.hcl lab.pkrvars.hcl
```

5. Validate the configuration:

```bash
packer validate -var-file="lab.pkrvars.hcl" .
```

6. Build the image:

```bash
packer build -var-file="lab.pkrvars.hcl" .
```

### Verify the image

```bash
az image show --resource-group YOUR_RESOURCE_GROUP --name YOUR_IMAGE_NAME --output json
```

### Testing

I deployed a test VM using the generated Azure Managed Image and verified that the custom Nginx website was accessible over HTTP with a `200 OK` response. After testing, I deleted the temporary VM and its related resources to avoid unnecessary Azure costs.

### Learning notes

This project helped me understand Packer templates, plugins, variables, Azure builders, shell provisioners, Ansible provisioners, playbooks, roles, tasks, handlers, Jinja2 templates, passing variables from Packer to Ansible, manifest post-processors, VM generalization, image capture, and temporary resource cleanup.

More projects and improvements will be added as I continue learning Packer.
