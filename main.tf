data "terraform_remote_state" "remote_outputs_3" {
  backend = "remote"

  config = {
    organization = var.Terraformcloud_org_name
    workspaces = {
      name = var.workspaceforDualTGW-Parent
    }
  }
}

data "terraform_remote_state" "remote_outputs_4" {
  backend = "remote"

  config = {
    organization = var.Terraformcloud_org_name
    workspaces = {
      name = var.workspaceforTGWattachements
    }
  }
}
resource "aws_ec2_transit_gateway_route" "static_parent_01" {
  for_each = toset(var.tgw_static_routes_parent_01)

  transit_gateway_route_table_id = data.terraform_remote_state.remote_outputs_3.outputs.TGW_DEFAULT_RT_ID_Parent
  destination_cidr_block         = each.value
  transit_gateway_attachment_id  = data.terraform_remote_state.remote_outputs_4.outputs.TGW01_to_TGW02_Peering_Attachment_ID
}


resource "aws_ec2_transit_gateway_route" "static_parent_02" {
  for_each = toset(var.tgw_static_routes_parent_02)

  transit_gateway_route_table_id = data.terraform_remote_state.remote_outputs_3.outputs.TGW_DEFAULT_RT_ID_Parent_2
  destination_cidr_block         = each.value
  transit_gateway_attachment_id  = data.terraform_remote_state.remote_outputs_4.outputs.TGW01_to_TGW02_Peering_Attachment_ID
  provider = aws.secondary
}
