# Subnet Module

<p align="center">
  <a href="https://github.com/">
    <img src="https://img.shields.io/badge/GitHub-View%20Repository-181717?logo=github&logoColor=white" alt="GitHub repository">
  </a>
  <img src="https://img.shields.io/badge/Terraform-%3E%3D1.5-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-AzureRM-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
</p>


Reusable Terraform module to create multiple Subnets inside existing Azure VNets.

## Inputs

| Name | Type | Required | Description |
|---|---|---:|---|
| `subnets` | `map(object)` | Yes | Map of Subnet configurations |
| `name` | `string` | Yes | Subnet name |
| `resource_group_name` | `string` | Yes | Resource Group name |
| `virtual_network_name` | `string` | Yes | Parent VNet name |
| `address_prefixes` | `list(string)` | Yes | Subnet CIDR ranges |
| `timeouts` | `object` | No | Create/read/update/delete timeouts |

## Example input

```hcl
subnets = {{
  frontend = {{
    name                 = "snet-frontend"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }}

  backend = {{
    name                 = "snet-backend"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.2.0/24"]
  }}
}}
```

## Root module call

```hcl
module "subnet" {{
  source  = "../../modules/subnet" (or) source     = "git::https://github.com/SukhjiwanSinghAulakh/subnet.git"
  subnets = var.subnets

  depends_on = [module.vnet]
}}
```

## Input explanation

- `virtual_network_name` identifies the VNet that contains the Subnet.
- `address_prefixes` must fit within the parent VNet address space.
- The VNet must exist before the Subnet is created.
- Avoid overlapping Subnet CIDR ranges within the same VNet.

## Run

```bash
terraform init (or) terraform init -upgrade
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
