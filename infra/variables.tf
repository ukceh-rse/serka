variable "deployment" {
  description = "test: a small instance with the 100-dataset bundle (dump-100.rdb); full: a 16 GB instance with the full bundle (dump-full.rdb)"
  type        = string

  validation {
    condition     = contains(["test", "full"], var.deployment)
    error_message = "deployment must be \"test\" or \"full\"."
  }
}

variable "vpc_id" {
  description = "Existing VPC ID where resources will be deployed"
  type        = string
}

variable "subnet_id" {
  description = "Existing subnet ID where the EC2 instance will be launched"
  type        = string
}

variable "git_ref" {
  description = "Branch, tag or commit of the serka repository to deploy"
  type        = string
  default     = "main"
}

variable "ssm_security_group_ids" {
  description = "Existing security groups to attach so the instance can reach the VPC's SSM endpoints, when those endpoints only allow listed groups"
  type        = list(string)
  default     = []
}

variable "alb_security_group_id" {
  description = "Security group of an existing load balancer allowed to reach the UI on port 8080"
  type        = string
  default     = null
}
