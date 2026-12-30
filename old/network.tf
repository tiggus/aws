resource "aws_vpc" "vpc" {
  count              = var.create_vpc ? 1 : 0
  cidr_block         = var.ip_cidr_range
  instance_tenancy   = "default"
  enable_dns_support = var.enable_dns_support
}

resource "aws_subnet" "private" {
  count                           = var.create_private_subnets ? (length(var.ip_private_subnets)) : 0
  vpc_id                          = aws_vpc.vpc[0].id
  cidr_block                      = var.ip_private_subnets[count.index]
  availability_zone               = data.aws_availability_zones.available.names[count.index]
  assign_ipv6_address_on_creation = false
}

#"name": "${tolist(resource.aws_acm_certificate.subdomains_cert_test1.domain_validation_options)[0].resource_record_name}",


resource "aws_security_group" "bastion" {
  name        = "bastion"
  description = "allow ssm"
  vpc_id      = aws_vpc.vpc[0].id
  tags = {
    Name = "bastion"
  }
}

resource "aws_ec2_instance_connect_endpoint" "example" {
  subnet_id = aws_subnet.private[0].id
}

resource "aws_vpc_security_group_egress_rule" "https" {
  security_group_id = aws_security_group.bastion.id

  cidr_ipv4   = "10.0.0.0/16"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
  tags = {
    Name = "ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.bastion.id

  cidr_ipv4   = "147.161.236.0/24" #zscaler
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
  tags = {
    Name = "ssh"
  }
}
