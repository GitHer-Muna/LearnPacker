# LearnPacker

A hands-on learning repository for HashiCorp Packer.

This repository documents my practical learning journey with Packer, starting with building custom machine images on Microsoft Azure.

## Project 1: Ubuntu 24.04 Golden Image

In this project, I used HashiCorp Packer to create a custom Ubuntu 24.04 LTS image on Azure.

The process starts with an existing Ubuntu base image. Packer creates a temporary Azure VM, connects through SSH, and runs Bash provisioning scripts to install Nginx, Git, curl, and jq, and configure a custom Nginx welcome page.

After verifying the installed tools and website, Packer generalizes the VM and captures it as an Azure Managed Image. I also added a manifest post-processor to record build information.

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

### Build instructions

1. Authenticate with Azure:

```cmd
az login
```

2. Navigate to the Packer directory:

```cmd
cd packer
```

3. Initialize Packer:

```cmd
packer init .
```

4. Copy the example variables file and update its values:

```cmd
copy lab.pkrvars.example.hcl lab.pkrvars.hcl
```

5. Validate the configuration:

```cmd
packer validate -var-file="lab.pkrvars.hcl" .
```

6. Build the image:

```cmd
packer build -var-file="lab.pkrvars.hcl" .
```

### Verify the image

```cmd
az image show --resource-group YOUR_RESOURCE_GROUP --name YOUR_IMAGE_NAME --output json
```

### Testing

I deployed a test VM using the generated Azure Managed Image and verified that the custom Nginx website was accessible over HTTP. After testing, I deleted the temporary VM and its related resources to avoid unnecessary Azure costs.

### Learning notes

This project helped me understand Packer templates, plugins, variables, Azure builders, shell provisioners, custom website configuration, manifest post-processors, VM generalization, image capture, and temporary resource cleanup.

More projects and improvements will be added as I continue learning Packer.