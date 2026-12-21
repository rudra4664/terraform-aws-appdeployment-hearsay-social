variable "env" {
  description = "Environment (dev, qa, stage, prod or test)."
  type        = string
}

variable "lob" {
  description = "Line of Business."
  type        = string
}

variable "tf_org" {
  description = "Terraform Cloud Organisation."
  type        = string
  const       = true
}
