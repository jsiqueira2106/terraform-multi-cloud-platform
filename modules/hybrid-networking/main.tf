# Tailscale VPN for hybrid AWS ↔ GCP connectivity (as used in production at PMY)

resource "google_compute_firewall" "tailscale" {
  name    = "allow-tailscale"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["41641"]
  }
  source_ranges = ["0.0.0.0/0"]
}