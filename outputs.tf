output "vpc_id" {
  value = module.vpc.vpc_id
}

output "ec2_id" {
  value = module.ec2.instance_id
}

output "bucket" {
  value = module.s3.bucket_name
}