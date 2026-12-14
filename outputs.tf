output "webserver_public_ip" {
  value = module.myapp-webserver.instance.public_ip
}

output "web1_private_ip" {
  value = module.myapp-web-1.instance.private_ip
}

output "web2_private_ip" {
  value = module.myapp-web-2.instance.private_ip
}
