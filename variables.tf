variable "demo_secret" {
  type      = string
  sensitive = true
  default   = "It's not a real secret"
}