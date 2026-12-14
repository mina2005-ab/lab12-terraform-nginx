module "myapp-webserver" {
  source              = "./modules/webserver"
  vpc_id              = aws_vpc.myapp-vpc.id
  my_ip               = var.my_ip
  env_prefix          = var.env_prefix
  image_name          = "al2023-ami-*-x86_64"
  instance_type       = var.instance_type
  subnet_id           = module.myapp-subnet.subnet.id
  avail_zone          = var.avail_zone
  public_key_location = var.public_key_location
  script_file         = "entry-script.sh"
}

module "myapp-web-1" {
  source              = "./modules/webserver"
  vpc_id              = aws_vpc.myapp-vpc.id
  my_ip               = var.my_ip
  env_prefix          = "${var.env_prefix}-web1"
  image_name          = "al2023-ami-*-x86_64"
  instance_type       = var.instance_type
  subnet_id           = module.myapp-subnet.subnet.id
  avail_zone          = var.avail_zone
  public_key_location = var.public_key_location
  script_file         = "apache.sh"
}

module "myapp-web-2" {
  source              = "./modules/webserver"
  vpc_id              = aws_vpc.myapp-vpc.id
  my_ip               = var.my_ip
  env_prefix          = "${var.env_prefix}-web2"
  image_name          = "al2023-ami-*-x86_64"
  instance_type       = var.instance_type
  subnet_id           = module.myapp-subnet.subnet.id
  avail_zone          = var.avail_zone
  public_key_location = var.public_key_location
  script_file         = "apache.sh"
}
