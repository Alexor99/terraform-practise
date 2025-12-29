locals {
  office_ips = [
    "95.x.x.x/32",
    "96.x.x.x/32"
  ]
  #Find specific AZs zone_id
  az_map = zipmap(
    data.aws_availability_zones.az.names,
    data.aws_availability_zones.az.zone_ids
  )
  filtered_azs = [
    for name, id in local.az_map :
    name if id == "use1-az1" || id == "use1-az2"
  ]
  envs = {
    dev   = module.dev
    # prod   = module.prod
  }
}
