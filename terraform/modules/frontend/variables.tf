variable "namespace" {
  description = "Namespace to deploy the frontend into."
  type        = string
}

variable "image" {
  description = "Frontend container image."
  type        = string
}

variable "replicas" {
  description = "Number of frontend pods."
  type        = number
}

variable "api_url" {
  description = "Backend URL used by the frontend server (in-cluster)."
  type        = string
}
