output "endpoint" {
  value = "${aws_elasticache_cluster.main.cache_nodes[0].address}:${aws_elasticache_cluster.main.cache_nodes[0].port}"
}

output "address" {
  value = aws_elasticache_cluster.main.cache_nodes[0].address
}

output "security_group_id" {
  value = aws_security_group.redis.id
}