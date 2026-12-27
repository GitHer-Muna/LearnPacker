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
  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true

    custom_data = {
      image_name    = var.image_name
      os            = "Ubuntu 24.04"
      web_server    = "Nginx"
      website_title = var.website_title
    }
  }
}
