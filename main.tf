# Глобальні теги через labels
locals {
  common_labels = {
    student = "razumna-anzhelika"
    variant = "var-17"
    env     = "dev"
  }
}

# Створення VPC
resource "google_compute_network" "vpc_network" {
  name                    = "lab3-vpc-var17"
  auto_create_subnetworks = false
}

# Підмережа A (10.17.10.0/24)
resource "google_compute_subnetwork" "subnet_a" {
  name          = "subnet-a-var17"
  ip_cidr_range = "10.17.10.0/24"
  region        = var.region
  network       = google_compute_network.vpc_network.id
}

# Підмережа B (10.17.20.0/24)
resource "google_compute_subnetwork" "subnet_b" {
  name          = "subnet-b-var17"
  ip_cidr_range = "10.17.20.0/24"
  region        = var.region
  network       = google_compute_network.vpc_network.id
}

# Firewall (Security Group) - Дозволяємо SSH та порт 8081
resource "google_compute_firewall" "firewall" {
  name    = "allow-ssh-web-var17"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["22", var.web_port]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Розгортання ВМ (Instance)
resource "google_compute_instance" "vm_instance" {
  name         = "lab3-instance-var17"
  machine_type = "e2-micro"
  zone         = "${var.region}-a"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet_a.id
    access_config {
      # Надає зовнішню IP-адресу
    }
  }

  # --- ВІДСТЕЖЕННЯ ЗМІН ---
  # Додаємо унікальний ідентифікатор до метаданих.
  # Кожна зміна в index.html змусить скрипт переписати файли.
  metadata = {
    html_content_hash = md5(file("${path.module}/index.html"))
  }

  # --- ПЕРЕДАЧА СКРИПТА ---
  metadata_startup_script = templatefile("${path.module}/bootstrap.sh", {
    web_port     = var.web_port,
    server_name  = "var17.local",
    doc_root     = "/var/www/site_17",
    html_content = file("${path.module}/index.html")
  })

  labels = local.common_labels
}