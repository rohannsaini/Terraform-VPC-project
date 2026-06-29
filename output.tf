
# # output "bucket_name" {
# #   value = aws_s3_bucket.DEMO_BUCKET.bucket
# # }
# # variable "env" {
# #   description = "The environment for the resources"
# #   type        = string
# #   default     = "Dev"
# # }
# # variable "bucket_names" {
# #   description = "The names of the S3 buckets to create"
# #   type        = list(string)
# #   default     = ["fhasdfhsui3232", "sjggnsmgfklg444", "fgngkeosol6765y"]
# # }

variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = list(string)
  default     = ["10.0.0.0/16","172.16.0.0/12","0.0.0.0/0"]
}

variable "ingress_values" {
  description = "The CIDR block for the ingress rule"
  type        = tuple([number, string, number])
  default     = [443, "tcp", 443]
}

# variable "environment" {
#   description = "The environment for the resources"
#   type        = string
#   default     = "Dev"
# }