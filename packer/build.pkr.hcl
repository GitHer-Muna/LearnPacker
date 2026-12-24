build {
  name = "ubuntu-golden-image"

  sources = [
    "source.azure-arm.ubuntu"
  ]

  provisioner "shell" {
    script = "../scripts/install-tools.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "WEBSITE_TITLE=${var.website_title}",
      "WEBSITE_MESSAGE=${var.website_message}"
    ]

    script = "../scripts/configure-website.sh"
  }

  provisioner "shell" {
    inline = [
      "echo 'Checking installed software...'",
      "nginx -v",
      "git --version",
      "curl --version",
      "jq --version",
      "curl --fail http://localhost/",
      "echo 'Image provisioning completed successfully.'"
    ]
  }
}
