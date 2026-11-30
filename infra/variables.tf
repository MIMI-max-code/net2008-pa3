variable "report_port" {
  description = "Host port that connects to the report container pa3-report"
  type        = number
  default     = 8800
}
variable "student_id_last4" {
  description = "Last 4 numbers of student ID"
  type        = string
}
