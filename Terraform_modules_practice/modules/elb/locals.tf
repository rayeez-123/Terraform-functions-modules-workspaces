locals {
  Owner      = "Rayeez-DevOps"
  TeamDL     = "mohdrayees1234@gmail.com"
  costcenter = "Hyd8080"
}

locals {
  all_instance_ids = concat(var.public_instances_ids[*], var.private_instances_ids[*])
}
