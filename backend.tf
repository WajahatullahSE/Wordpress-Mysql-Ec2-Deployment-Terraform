#create a s3 bucket and input the details here.
terraform {
  backend "s3" {
    bucket         = "wu-s3-bucket"   
    key            = "wordpress/terraform.tfstate" 
    region         = "us-west-2"
    encrypt        = true
  }
}
