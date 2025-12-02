# create route server peers for RS in subnet2

resource "aws_vpc_route_server_peer" "subnet2_ep1_rosa_router2" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs2-subnet2-ep1.route_server_endpoint_id
  peer_address = data.external.wait_for_router2.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs2_subnet2_ep1_rosa_router2_peer"
    }
  )
}
resource "aws_vpc_route_server_peer" "subnet2_ep2_rosa_router2" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs2-subnet2-ep2.route_server_endpoint_id
  peer_address = data.external.wait_for_router2.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs2_subnet2_ep2_rosa_router2_peer"
    }
  )
}
