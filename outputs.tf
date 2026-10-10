output "cdn_profiles" {
  description = "Map (same keys as var.cdn_profiles) of every output from each classic Azure CDN profiles -- set sku_name to Standard_Microsoft / Standard_Akamai / Standard_Verizon / Premium_Verizon created -- see upstream module docs for the full shape."
  value       = module.cdn_profile
}
