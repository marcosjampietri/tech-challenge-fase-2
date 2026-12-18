resource "aws_security_group" "rds" {
  name        = "${var.project_prefix}-sgzao-rds"
  description = "Security group for ToggleMaster RDS"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_prefix}-sgzao-rds" }
}

resource "aws_db_subnet_group" "main" {
  name       = "${var.project_prefix}-dbzao-subnets"
  subnet_ids = var.subnet_ids

  tags = { Name = "${var.project_prefix}-dbzao-subnets" }
}

resource "aws_db_instance" "main" {
  for_each = var.databases

  identifier              = each.value.identifier
  db_name                 = each.value.db_name
  engine                  = "postgres"
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  allocated_storage       = var.allocated_storage
  storage_type            = "gp2"
  username                = var.master_username
  password                = var.master_password
  db_subnet_group_name    = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  publicly_accessible     = false
  skip_final_snapshot     = true
  backup_retention_period = 0

  tags = { Name = each.value.identifier }


}