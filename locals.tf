data "external" "wait_for_router1" {
  program = ["bash", "${path.module}/scripts/wait_for_instance.sh"]
  depends_on = [module.hcp]

  query = {
    tag_key   = "bgp_router_subnet"
    tag_value = "1"
    region    = var.aws_region
    timeout_s = 3600
    sleep_s   = 10
  }
}
data "external" "wait_for_router2" {
  program = ["bash", "${path.module}/scripts/wait_for_instance.sh"]
  depends_on = [module.hcp]

  query = {
    tag_key   = "bgp_router_subnet"
    tag_value = "2"
    region    = var.aws_region
    timeout_s = 3600
    sleep_s   = 10
  }
}
data "external" "wait_for_router3" {
  program = ["bash", "${path.module}/scripts/wait_for_instance.sh"]
  depends_on = [module.hcp]

  query = {
    tag_key   = "bgp_router_subnet"
    tag_value = "3"
    region    = var.aws_region
    timeout_s = 3600
    sleep_s   = 10
  }
}

# run script to disable src/dst checking of all ec2 instances with tag bgp_router=true
resource "null_resource" "disable_src_dst_check_sh" {
  provisioner "local-exec" {
    command = "${path.module}/scripts/disable_src_dst_check.sh"
    interpreter = ["/bin/bash"]
  }
  depends_on = [data.external.wait_for_router1 , data.external.wait_for_router2 , data.external.wait_for_router3]
}

locals {
  tags = {
    Owner = var.owner
    Project = var.project
  }
  router1_ip = data.external.wait_for_router1.result.private_ip
  router2_ip = data.external.wait_for_router2.result.private_ip
  router3_ip = data.external.wait_for_router3.result.private_ip
}
