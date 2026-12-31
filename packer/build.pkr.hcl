build {
  name = "ubuntu-golden-image"

  sources = [
    "source.azure-arm.ubuntu"
  ]

  provisioner "ansible" {
    command       = "/usr/bin/ansible-playbook"
    playbook_file = "../ansible/playbook.yml"
    user          = var.ssh_username
    use_proxy     = false

    extra_arguments = [
      "--extra-vars",
      jsonencode({
        website_title   = var.website_title
        website_message = var.website_message
      })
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
