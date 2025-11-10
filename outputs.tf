output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "private_subnet_id" {
  value = module.network.private_subnet_id
}

output "nat_id" {
  value = module.network.nat_id
}

output "wordpress_public_ip" {
  value = module.ec2.wordpress_public_ip
}

output "mysql_private_ip" {
  value = module.ec2.mysql_private_ip
}
