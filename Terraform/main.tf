data "azurerm_resource_group" "project" {
  name = "Proj-Security-RG"
}

# Display the name of the existing Azure resource group.
output "project_resource_group_name" {
  description = "Name of the project resource group"
  value       = data.azurerm_resource_group.project.name
}

# Display the Azure region where the resource group is located.
output "project_resource_group_location" {
  description = "Azure region of the project resource group"
  value       = data.azurerm_resource_group.project.location
}

