output "report_url" {
  description = "Link to the report"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Last 4 numbers of student ID"
  value       = var.student_id_last4
}
