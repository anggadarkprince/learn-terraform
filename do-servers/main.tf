terraform {
  required_version = ">= 1.5.0"

  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

provider "digitalocean" {
  token = var.do_token
}

resource "digitalocean_droplet" "web" {
  count  = 2
  name   = "web-${count.index + 1}"
  region = var.region
  size   = var.droplet_size
  image  = var.image
  tags   = ["terraform", "web"]

  ssh_keys = var.ssh_key_ids
}

output "server_ips" {
  value = digitalocean_droplet.web[*].ipv4_address
}