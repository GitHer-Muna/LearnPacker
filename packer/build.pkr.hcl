build {
  name = "ubuntu-golden-image"

  sources = [
    "source.azure-arm.ubuntu"
  ]

  provisioner "shell" {
    script = "../scripts/install-tools.sh"
  }

  provisioner "shell" {
    inline = [
      "echo 'Checking installed software...'",
      "nginx -v",
      "git --version",
      "curl --version",
      "jq --version",
      "echo 'Image provisioning completed successfully.'"
    ]
  }
}