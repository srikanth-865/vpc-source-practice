locals {
  common_tags = { 
    project = var.project
    environment = var.environment
    Name = "${var.project}-${var.environment}"
  }
  Name = "${var.project}-${var.environment}"
  zone_id = slice(data.aws_availability_zones.available.names,0,2)
  
}