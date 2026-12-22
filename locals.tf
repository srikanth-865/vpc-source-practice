locals {
  common_tags = { 
    project = var.project
    environment = var.environment
    Name = "${var.project}-${var.environment}"
  }
  Name = "${var.project}-${var.environment}"
  # zone_id = data.aws_availability_zones.available
  
}