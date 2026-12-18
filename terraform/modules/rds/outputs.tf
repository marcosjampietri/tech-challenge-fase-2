output "endpoints" {
  value = { for k, db in aws_db_instance.main : k => "${db.address}:${db.port}" }
}

output "addresses" {
  value = { for k, db in aws_db_instance.main : k => db.address }
}

output "security_group_id" {
  value = aws_security_group.rds.id
}