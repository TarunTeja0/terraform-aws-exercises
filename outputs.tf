output "vpc_id" {
  value = module.network.vpc_id
}

output "web_server_ids" {
  value = {
    for key, instance in aws_instance.web :
    key => instance.id
  }
}

output "web_server_ips" {
  value = {
    for key, instance in aws_instance.web :
    key => instance.public_ip
  }
}

output "web_urls" {
  value = {
    for key, instance in aws_instance.web :
    key => "http://${instance.public_ip}"
  }
}

