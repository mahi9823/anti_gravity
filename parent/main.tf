# 1. Resource Group Child Module with for_each
module "resource_group" {
  source   = "../modules/resource_group"
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = lookup(each.value, "tags", {})
}

# 2. ACR Child Module with for_each
module "acr" {
  source   = "../modules/acr"
  for_each = var.acrs

  name                = each.value.name
  resource_group_name = module.resource_group[each.value.resource_group_key].name
  location            = module.resource_group[each.value.resource_group_key].location
  sku                 = lookup(each.value, "sku", "Standard")
  admin_enabled       = lookup(each.value, "admin_enabled", false)
  tags                = lookup(each.value, "tags", {})
}

# 3. AKS Child Module with for_each
module "aks" {
  source   = "../modules/aks"
  for_each = var.aks_clusters

  name                = each.value.name
  resource_group_name = module.resource_group[each.value.resource_group_key].name
  location            = module.resource_group[each.value.resource_group_key].location
  dns_prefix          = each.value.dns_prefix
  default_node_pool   = each.value.default_node_pool
  enable_acr_pull     = each.value.acr_key != null
  attach_acr_id       = each.value.acr_key != null ? module.acr[each.value.acr_key].id : null
  tags                = lookup(each.value, "tags", {})
}
