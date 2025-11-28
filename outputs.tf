output "rosa_bgp_asn" {
  value = var.rosa_bgp_asn
}

output "vpc1-rs1-subnet1-ep1_ip" {
  value = aws_vpc_route_server_endpoint.vpc1-rs1-subnet1-ep1.eni_address
}
output "vpc1-rs1-subnet1-ep2_ip" {
  value = aws_vpc_route_server_endpoint.vpc1-rs1-subnet1-ep2.eni_address
}

output "vpc1-rs2-subnet2-ep1_ip" {
  value = aws_vpc_route_server_endpoint.vpc1-rs2-subnet2-ep1.eni_address
}
output "vpc1-rs2-subnet2-ep2_ip" {
  value = aws_vpc_route_server_endpoint.vpc1-rs2-subnet2-ep2.eni_address
}

output "vpc1-rs3-subnet3-ep1_ip" {
  value = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep1.eni_address
}
output "vpc1-rs3-subnet3-ep2_ip" {

  value = aws_vpc_route_server_endpoint.vpc1-rs3-subnet3-ep2.eni_address
}
output "vpc1-rs1-asn" {
  value = aws_vpc_route_server.vpc1-rs1.amazon_side_asn
}
output "vpc1-rs2-asn" {
  value = aws_vpc_route_server.vpc1-rs2.amazon_side_asn
}
output "vpc1-rs3-asn" {
  value = aws_vpc_route_server.vpc1-rs3.amazon_side_asn
}
