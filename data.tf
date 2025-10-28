/* data "aws_vpc" "retrieve_vpc" {
  filter {
    name = "tag:Name"
    #values = ["roboshop-dev"]
    values = ["${var.project_name}-${var.environment}"]
  }
   
}

 */