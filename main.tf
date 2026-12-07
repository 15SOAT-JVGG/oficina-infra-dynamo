resource "aws_dynamodb_table" "stock" {
  name         = "oficina-execution-stock-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "partId"
  attribute {
    name = "partId"
    type = "S"
  }
  point_in_time_recovery { enabled = var.environment == "production" }
  deletion_protection_enabled = var.environment == "production"

  tags = { Owner = "execution" }
}

resource "aws_dynamodb_table" "reservations" {
  name         = "oficina-execution-reservations-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "reservationId"

  attribute {
    name = "reservationId"
    type = "S"
  }

  point_in_time_recovery { enabled = var.environment == "production" }
  deletion_protection_enabled = var.environment == "production"

  tags = { Owner = "execution" }
}

resource "aws_dynamodb_table" "inbox" {
  name         = "oficina-execution-inbox-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "eventId"

  attribute {
    name = "eventId"
    type = "S"
  }

  point_in_time_recovery { enabled = var.environment == "production" }
  deletion_protection_enabled = var.environment == "production"

  tags = { Owner = "execution" }
}

resource "aws_dynamodb_table" "outbox" {
  name         = "oficina-execution-outbox-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "eventId"

  attribute {
    name = "eventId"
    type = "S"
  }

  point_in_time_recovery { enabled = var.environment == "production" }
  deletion_protection_enabled = var.environment == "production"

  tags = { Owner = "execution" }
}
