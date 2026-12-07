output "stock_table_name" { value = aws_dynamodb_table.stock.name }
output "stock_table_arn" { value = aws_dynamodb_table.stock.arn }
output "reservations_table_name" { value = aws_dynamodb_table.reservations.name }
output "reservations_table_arn" { value = aws_dynamodb_table.reservations.arn }
output "inbox_table_name" { value = aws_dynamodb_table.inbox.name }
output "inbox_table_arn" { value = aws_dynamodb_table.inbox.arn }
output "outbox_table_name" { value = aws_dynamodb_table.outbox.name }
output "outbox_table_arn" { value = aws_dynamodb_table.outbox.arn }

output "execution_table_names" {
  value = {
    stock        = aws_dynamodb_table.stock.name
    reservations = aws_dynamodb_table.reservations.name
    inbox        = aws_dynamodb_table.inbox.name
    outbox       = aws_dynamodb_table.outbox.name
  }
}
