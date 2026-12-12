data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "cdn_profile" {
  source   = "Azure/avm-res-cdn-profile/azurerm"
  version  = "0.1.9"
  for_each = var.cdn_profiles

  name                         = local.cdn_profiles_names[each.key]
  location                     = var.location
  resource_group_name          = var.resource_group_name
  tags                         = local.cdn_profiles_tags[each.key]
  enable_telemetry             = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  response_timeout_seconds     = each.value.response_timeout_seconds
  sku                          = each.value.sku
  cdn_endpoints                = each.value.cdn_endpoints
  diagnostic_settings          = each.value.diagnostic_settings
  front_door_custom_domains    = each.value.front_door_custom_domains
  front_door_endpoints         = each.value.front_door_endpoints
  managed_identities           = each.value.managed_identities
  front_door_firewall_policies = each.value.front_door_firewall_policies
  front_door_secrets           = each.value.front_door_secrets
  lock                         = each.value.lock
  metric_alerts                = each.value.metric_alerts
  front_door_origin_groups     = each.value.front_door_origin_groups
  front_door_origins           = each.value.front_door_origins
  front_door_routes            = each.value.front_door_routes
  front_door_rule_sets         = each.value.front_door_rule_sets
  cdn_endpoint_custom_domains  = each.value.cdn_endpoint_custom_domains
  front_door_security_policies = each.value.front_door_security_policies
  role_assignments             = each.value.role_assignments
  front_door_rules             = each.value.front_door_rules
}
