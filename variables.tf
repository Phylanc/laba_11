variable "ssh_key" {
  description = "My SSH public key"
  type        = string
  default     = "ssh-rsa 3e36edb7-e20f-4c7d-987f-b9c9992aab7c"  
  sensitive   = true
}

variable "password" {
  description = "12345678"
  type        = string
  sensitive   = true
  
}