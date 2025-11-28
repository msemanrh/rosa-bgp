# create route server peers for RS in subnet3

resource "aws_vpc_route_server_peer" "subnet3_ep1_rosa_router1" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep1.route_server_endpoint_id
  peer_address = data.external.wait_for_router1.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive"
  }
  tags = merge(
    local.tags,
    {
      Name = "rs3-subnet3_ep1_rosa_router1_peer"
    }
  )
}
resource "aws_vpc_route_server_peer" "subnet3_ep2_rosa_router1" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep2.route_server_endpoint_id
  peer_address = data.external.wait_for_router1.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs3_subnet3_ep2_rosa_router1_peer"
    }
  )
}

resource "aws_vpc_route_server_peer" "subnet3_ep1_rosa_router2" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep1.route_server_endpoint_id
  peer_address = data.external.wait_for_router2.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs3_subnet3_ep1_rosa_router2_peer"
    }
  )
}
resource "aws_vpc_route_server_peer" "subnet3_ep2_rosa_router2" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep2.route_server_endpoint_id
  peer_address = data.external.wait_for_router2.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs3_subnet3_ep2_rosa_router2_peer"
    }
  )
}

resource "aws_vpc_route_server_peer" "subnet3_ep1_rosa_router3" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep1.route_server_endpoint_id
  peer_address = data.external.wait_for_router3.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
    Name = "rs3_subnet3_ep1_rosa_router3_peer"
    }
  )
}
resource "aws_vpc_route_server_peer" "subnet3_ep2_rosa_router3" {
  route_server_endpoint_id = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep2.route_server_endpoint_id
  peer_address = data.external.wait_for_router3.result.private_ip
  depends_on = [module.hcp]
  bgp_options {
    peer_asn = var.rosa_bgp_asn
    peer_liveness_detection = "bgp-keepalive" #need to check why bfd isnt working
  }
  tags = merge(
    local.tags,
    {
      Name = "rs3_subnet3_ep2_rosa_router3_peer"
    }
  )
}

