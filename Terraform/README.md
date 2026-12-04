# Terraform - Infrastructure as Code

## Overview

This directory contains the Terraform implementation of my Azure Cloud Security Lab.

The original Azure environment was configured through the Azure Portal. I am extending the project by introducing Terraform to manage the existing infrastructure using Infrastructure as Code (IaC).

Instead of relying exclusively on manual configuration through the Azure Portal, Terraform allows infrastructure to be described in configuration files and managed through a repeatable workflow.

## Objectives

- Introduce Infrastructure as Code into an existing Azure environment.
- Use Terraform's HashiCorp Configuration Language (HCL).
- Connect Terraform to Microsoft Azure using the AzureRM provider.
- Import existing Azure resources into Terraform state.
- Manage network infrastructure through Terraform.
- Manage identity, access control, and governance configurations where supported.
- Use Terraform plan and apply to review and manage infrastructure changes.
- Store Terraform configuration in GitHub and execute Terraform remotely through HCP Terraform.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| HCP Terraform | Remote execution and state management |
| GitHub | Source control and configuration storage |
| Microsoft Azure | Cloud infrastructure |
| AzureRM Provider | Terraform integration with Azure |
| Microsoft Entra ID Provider | Identity and group management |
| OpenID Connect | Secure authentication between HCP Terraform and Azure |

## Implementation Approach

The existing Azure infrastructure will be imported into Terraform rather than recreated.

This allows Terraform to begin managing resources that were originally configured manually.

The implementation will follow these stages:

1. Configure HCP Terraform and connect the GitHub repository.
2. Establish secure authentication between HCP Terraform and Azure.
3. Configure Terraform providers and variables.
4. Identify and import existing Azure resources.
5. Compare Terraform configuration against the existing infrastructure.
6. Review Terraform plans before applying changes.
7. Verify that Terraform and Azure remain synchronized.

## Security Considerations

- Terraform state files must not be committed to a public repository.
- Credentials must not be stored in Terraform configuration files.
- OpenID Connect will be used where supported to avoid permanent credentials.
- Infrastructure changes will be reviewed through Terraform plans.
- Automatic application of infrastructure changes will remain disabled during implementation.

## Project Status

In Progress

The Terraform implementation is being added to the existing Azure Cloud Security Lab.
