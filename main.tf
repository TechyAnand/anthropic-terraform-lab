
# ============================================================
# Project     : Anthropic Terraform Provider Exploration
# Author      : Kartheek Anand
# Provider    : anthropics/anthropic
# Version     : 0.1.0 (Public Beta)
# Purpose     : Independent technical exploration
# ============================================================
#
# DISCLAIMER:
# This configuration is provided for informational and
# educational purposes only.
#
# It is an independent exploration based on publicly
# available documentation. It is not affiliated with,
# sponsored by, or endorsed by Anthropic or HashiCorp.
#
# Live authentication, API interactions and resource
# provisioning have not been performed.
#
# Review and validate configurations before using them.
# Never commit credentials or sensitive information.
#
# ============================================================

terraform {
  required_version = ">= 1.11.0"

  required_providers {
    anthropic = {
      source  = "anthropics/anthropic"
      version = "0.1.0"
    }
  }
}

# Organization ID from your Anthropic organization
variable "organization_id" {
  description = "Anthropic organization ID"
  type        = string
}

# Use a valid model identifier supported by your organization
variable "model_id" {
  description = "Anthropic model identifier"
  type        = string
}

provider "anthropic" {
  organization_id = var.organization_id
}

# ------------------------------------------------------------
# Agent Resource
# ------------------------------------------------------------

resource "anthropic_beta_agent" "assistant" {
  name        = "devsecops-assistant"
  description = "Terraform schema exploration example"

  system = "You are a DevSecOps assistant."

  model = {
    id = var.model_id
  }

  # Enable only selected built-in tools
  tools = [
    {
      agent_toolset_20260401 = {
        # Disable all tools by default
        default_config = {
          enabled = false
        }

        # Explicitly enable selected tools
        configs = [
          {
            bash = {
              enabled           = true
              permission_policy = "always_ask"
            }
          },
          {
            read = {
              enabled = true
            }
          },
          {
            write = {
              enabled = true
            }
          }
        ]
      }
    }
  ]
}

# ------------------------------------------------------------
# Environment Resource
# ------------------------------------------------------------

resource "anthropic_beta_environment" "sandbox" {
  name        = "devsecops-sandbox"
  description = "Terraform schema exploration lab"

  config = {
    cloud = {
      networking = {
        limited = {
          # Package managers and MCP server access disabled
          allow_package_managers = false
          allow_mcp_servers      = false

          # Example outbound host allow-list
          allowed_hosts = [
            "registry.terraform.io"
          ]
        }
      }
    }
  }
}
