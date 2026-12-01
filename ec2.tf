# Application tier: one instance per AZ in the private app subnets
resource "aws_instance" "app" {
  count                  = length(aws_subnet.private_app)
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_app[count.index].id
  vpc_security_group_ids = [aws_security_group.app.id]

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOT
    #!/bin/bash
    mkdir -p /opt/app && cd /opt/app
    echo "App tier ${count.index + 1} is alive" > index.html
    nohup python3 -m http.server 8080 &
  EOT

  tags = { Name = "${var.project_name}-app-${count.index + 1}" }
}
