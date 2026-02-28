variable "name" {
  type = string
}

variable "cluster_role_arn" {
  type = string
}

variable "cluster_role_policy_attachment_id" {
  type = string
}

variable "node_role_arn" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}
