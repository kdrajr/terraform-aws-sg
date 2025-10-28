resource "aws_security_group" "main" {
  name = var.sg_name
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # Allow all protocols
    cidr_blocks = ["0.0.0.0/0"] # Allow to anywhere
  }

  tags = merge(
    var.sg_tags,
    {
        Name = "${var.sg_name}"
    }
  )
}