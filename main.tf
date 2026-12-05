
# ============================================================
# Project     : Anthropic Terraform Provider Exploration
# Author      : Kartheek Anand
# Provider    : anthropics/anthropic
# Version     : 0.1.0 (Public Beta)
# Purpose     : Independent technical exploration and learning
# ============================================================
#
# DISCLAIMER:
# This configuration is provided for informational and
# educational purposes only.
#
# This is an independent exploration based on publicly
# available documentation. It is not affiliated with,
# sponsored by, or endorsed by Anthropic, HashiCorp,
# or any other organization.
#
# The examples have been locally explored and validated
# only to the extent described in the accompanying article.
# Live authentication, API interactions, and resource
# provisioning have not been performed.
#
# The organization ID and model ID below are placeholders.
# Review the official documentation and validate all
# configurations before using them in any environment.
#
# Product names and trademarks belong to their
# respective owners.
#
# ============================================================


# --------------------------------------------------
# Terraform and Provider Configuration
# --------------------------------------------------

terraform {
  required_version = ">= 1.11.0"

  required_providers {
    anthropic = {
      source  = "anthropics/anthropic"
      version = "0.1.0"
    }
  }
}


# --------------------------------------------------
# Anthropic Provider Configuration
# --------------------------------------------------

provider "anthropic" {
  # Dummy organization ID for exploration only
  organization_id = "00000000-0000-0000-0000-000000000000"
}


# --------------------------------------------------
# Agent Resource Configuration
# --------------------------------------------------

resource "anthropic_beta_agent" "assistant" {
  # Name assigned to the AI agent
  name = "devsecops-assistant"

  # Description of the agent
  description = "Terraform schema exploration example"

  # Instructions defining the agent's behaviour
  system = "You are a DevSecOps assistant."

  # Model configuration
  model = {
    # Placeholder model ID - not live verified
    id = "claude-model-placeholder"
  }

  # Selected built-in agent tools
  tools = [
    {
      agent_toolset_20260401 = {

        # Disable tools by default
        default_config = {
          enabled = false
        }

        configs = [
          {
            # Bash: Execute shell commands
            bash = {
              enabled           = true
              permission_policy = "always_ask"
            }
          },
          {
            # Read: Read files and inspect contents
            read = {
              enabled = true
            }
          },
          {
            # Write: Create or modify files
            write = {
              enabled = true
            }
          }
        ]
      }
    }
  ]
}


# --------------------------------------------------
# Environment Resource Configuration
# --------------------------------------------------

resource "anthropic_beta_environment" "sandbox" {
  # Name of the execution environment
  name = "devsecops-sandbox"

  # Description of the environment
  description = "Terraform schema exploration lab"

  # Cloud environment configuration
  config = {
    cloud = {
      networking = {
        limited = {
          # Disable package manager access
          allow_package_managers = false

          # Disable MCP server access
          allow_mcp_servers = false

          # Restrict allowed outbound hosts
          allowed_hosts = ["registry.terraform.io"]
        }
      }
    }
  }
}
