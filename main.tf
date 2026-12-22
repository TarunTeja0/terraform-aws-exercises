data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

module "network" {
  source = "./modules/network"

  project_name = var.project_name
}

locals {
  common_tags = {
    Project     = var.project_name
    ManagedBy   = "Terraform"
    Environment = "lab"
  }
}

resource "aws_instance" "web" {
  for_each = var.servers

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = each.value.instance_type
  subnet_id                   = module.network.public_subnet_id
  vpc_security_group_ids      = [module.network.web_security_group_id]
  associate_public_ip_address = true

  user_data = <<-USERDATA
    #!/bin/bash

    set -eux

    apt-get update -y
    apt-get install -y nginx

    cat > /var/www/html/index.html <<'EOF'
    <html>
      <body>
        <h1>Hello from ${each.value.name}</h1>
        <p>Managed by Terraform.</p>
        <p>Hostname: $(hostname)</p>
      </body>
    </html>
    EOF

    systemctl enable nginx
    systemctl restart nginx
  USERDATA

  tags = merge(local.common_tags, {
    Name = each.value.name
  })
}
