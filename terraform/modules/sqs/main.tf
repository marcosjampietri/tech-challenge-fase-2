resource "aws_sqs_queue" "main" {
  name                       = var.queue_name
  visibility_timeout_seconds = 60
  message_retention_seconds  = 345600
  receive_wait_time_seconds  = 20

  tags = {
    Name = "${var.project_prefix}-filona-dos-eventos"
  }
}