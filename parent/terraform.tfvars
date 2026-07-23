resource_groups = {
  rg_dev = {
    name     = "rg-dev-eastus"
    location = "East US"
    tags     = { Environment = "Dev", ManagedBy = "Terraform" }
  },
  rg_prod = {
    name     = "rg-prod-eastus"
    location = "East US"
    tags     = { Environment = "Prod", ManagedBy = "Terraform" }
  }
}

acrs = {
  acr_dev = {
    name               = "mydevacrregistry001"
    resource_group_key = "rg_dev"
    sku                = "Standard"
    admin_enabled      = false
    tags               = { Environment = "Dev" }
  },
  acr_prod = {
    name               = "myprodacrregistry001"
    resource_group_key = "rg_prod"
    sku                = "Premium"
    admin_enabled      = false
    tags               = { Environment = "Prod" }
  }
}

aks_clusters = {
  aks_dev = {
    name               = "aks-dev-cluster"
    resource_group_key = "rg_dev"
    dns_prefix         = "aksdev"
    acr_key            = "acr_dev"
    default_node_pool = {
      name       = "systempool"
      node_count = 1
      vm_size    = "Standard_D2s_v3"
    }
    tags               = { Environment = "Dev" }
  },
  aks_prod = {
    name               = "aks-prod-cluster"
    resource_group_key = "rg_prod"
    dns_prefix         = "aksprod"
    acr_key            = "acr_prod"
    default_node_pool = {
      name       = "systempool"
      node_count = 1
      vm_size    = "Standard_D2s_v3"
    }
    tags               = { Environment = "Prod" }
  }
}
