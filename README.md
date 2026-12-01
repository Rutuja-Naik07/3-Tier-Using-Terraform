# Highly Available 3-Tier Architecture (Terraform)
terraform init
terraform plan  -var="db_password=ChangeMe12345"
terraform apply -var="db_password=ChangeMe12345"
# Open the alb_dns_name output in a browser. Clean up with: terraform destroy -var="db_password=ChangeMe12345"
