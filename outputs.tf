output "alb_dns_name" {
  description = "Open this URL in your browser"
  value       = aws_lb.web.dns_name
}
output "rds_endpoint" {
  value = aws_db_instance.main.address
}
