terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~> 4.0"
        }
    }
}

provider "azurerm" {
    features {}
}

resource "azurerm_resource_group" "rg"{
    name               = "rg-learning"
    location           = "centralindia"
}

resource "azurerm_storage_account" "st" {
    name               = "stanirudha1212"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    account_tier        = "Standard"
    account_replication_type = "LRS"
}

output "storage_account_name" {
    value = azurerm_storage_account.st.name
}