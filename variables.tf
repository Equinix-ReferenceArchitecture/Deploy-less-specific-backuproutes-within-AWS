variable "aws_access_key" {
  type    = string
  default = ""
}

variable "aws_secret_key" {
  type    = string
  default = ""
}

variable "Terraformcloud_org_name" {
  description = "This is the org name for terraform cloud"
  type        = string
}

variable "workspaceforDualTGW-Parent" {
  description = "This is the workspace name of terraform cloud"
  type        = string
}

variable "workspaceforTGWattachements" {
  description = "This is the workspace name of terraform cloud"
  type        = string
}

variable "primary_aws_region" {
  description = "This is the aws primary region"
  type = string
}

variable "secondary_aws_region" {
  description = "This is the aws primary region"
  type = string
}

variable "tgw_static_routes_parent_01" {
  description = "Static routes for TGW Route Table Parent 01"
  type        = list(string)
}

variable "tgw_static_routes_parent_02" {
  description = "Static routes for TGW Route Table Parent 02"
  type        = list(string)
}
