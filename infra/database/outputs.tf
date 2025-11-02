output "docdb_connection_string" {
  description = "Connection string for the DocumentDB cluster"
  value       = "mongodb://${var.master_username}:${var.master_password}@${aws_docdb_cluster.db.endpoint}:${aws_docdb_cluster.db.port}/?tls=false&replicaSet=rs0&readPreference=primary&retryWrites=false"
}