# ────────────────────────────────────────────────────────────────
# FORMA RECOMENDADA: for_each (mais idiomática para nomes diferentes)
# ────────────────────────────────────────────────────────────────
resource "aws_ecr_repository" "main" {
  for_each = var.repositories

  name                 = "${var.project_prefix}-repozao-${each.value}"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  tags = {
    Name = "${var.project_prefix}-repozao-${each.value}"
  }
}

# ────────────────────────────────────────────────────────────────
# FORMA 2: count (funciona, mas referência é por índice — frágil se a ordem mudar)
# ────────────────────────────────────────────────────────────────
# resource "aws_ecr_repository" "main" {
#   count = length(var.repositories)
#   name  = "${var.project_prefix}-repozao-${var.repositories[count.index]}"
#   image_tag_mutability = "MUTABLE"
#   force_delete         = true
# }

# ────────────────────────────────────────────────────────────────
# FORMA 3: 5 blocos separados (mais explícito, porém repetitivo)
# ────────────────────────────────────────────────────────────────
# resource "aws_ecr_repository" "auth" {
#   name                 = "${var.project_prefix}-repozao-auth"
#   image_tag_mutability = "MUTABLE"
#   force_delete         = true
# }
# resource "aws_ecr_repository" "flag" { ... }
# resource "aws_ecr_repository" "targeting" { ... }
# resource "aws_ecr_repository" "evaluation" { ... }
# resource "aws_ecr_repository" "analytics" { ... }