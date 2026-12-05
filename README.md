# Exploring Anthropic Terraform Provider (Beta)

An independent technical exploration of Anthropic's Terraform Provider v0.1.0 (Public Beta), focusing on managing Claude Managed Agents and execution environments through Infrastructure as Code (IaC).

**Author:** Kartheek Anand  
**Provider:** `anthropics/anthropic`  
**Version:** `0.1.0`  
**Terraform:** 1.11 or later

---

## 1. Introduction

When Anthropic released its Terraform Provider in Public Beta, I was curious to understand what it offered and how it could fit into an Infrastructure as Code workflow.

Terraform is widely used for infrastructure automation. Bringing Claude platform resources into the Terraform ecosystem opens up interesting possibilities for managing AI agents and their execution environments through familiar IaC workflows.

This repository contains the example configurations and observations from my exploration of the provider, with a focus on the Agent and Environment resources.

The goal is to understand the available configuration options, explore the resource schemas, and examine how Terraform can be used to define these resources.

## 2. Resources Explored

### 2.1 Agent Resource

`anthropic_beta_agent`

The Agent resource supports configuration of:

- Agent name and description
- Model configuration
- System instructions
- Built-in agent tools
- MCP server connections
- Skills
- Metadata
- Multi-agent configuration

The example configuration in this repository explores three built-in tools:

| Tool | Description |
|---|---|
| Bash | Execute Bash commands |
| Read | Read files from the sandbox filesystem |
| Write | Write files to the sandbox filesystem |

These tools are configured through the `agent_toolset_20260401` toolset.

### 2.2 Environment Resource

`anthropic_beta_environment`

The Environment resource provides a unified configuration for cloud and self-hosted execution environments. It supports:

- Environment name and description
- Cloud and self-hosted environment configurations
- Cloud networking policies, including limited and unrestricted access
- Package installation through supported package managers such as `apt`, `cargo`, `gem`, `go`, `npm`, and `pip`
- Outbound network access control through `allowed_hosts`
- MCP server network access through `allow_mcp_servers`
- Package registry access through `allow_package_managers`

**Note:** Package installation is configured separately from network access. Under limited networking, `allow_package_managers` must be enabled when packages are specified.

## 3. Repository Structure

```text
anthropic-terraform-exploration/
├── main.tf
├── README.md
└── .gitignore
```

## 4. Prerequisites

Before using the configuration, ensure you have:

- Terraform CLI 1.11 or later
- Anthropic CLI (`ant`)
- An Anthropic organization with access to Claude Managed Agents
- Appropriate credentials for the resources you intend to manage
- Internet connectivity to access the Terraform Registry

## 5. Getting Started

Clone the repository:

```bash
git clone git@github.com:TechyAnand/anthropic-terraform-lab.git
cd anthropic-terraform-exploration
```

Initialize the Terraform working directory:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

These commands help check the Terraform configuration locally. Successful formatting and validation do not establish successful authentication, API communication, or resource provisioning.

## 6. Authentication

The provider supports authentication through the Anthropic CLI and other supported credential methods.

To sign in using the Anthropic CLI:

```bash
ant auth login
```

The CLI stores the login in a named profile that the provider can use.

The provider also supports credentials supplied through:

- `ANTHROPIC_API_KEY`
- `ANTHROPIC_AUTH_TOKEN`
- An explicitly configured provider profile

**Important:** Environment variables can take precedence over the active CLI profile. Check your credential configuration before running Terraform operations.

For details, refer to the [official authentication documentation](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication).

Live authentication was not performed during my exploration.

## 7. Testing Scope and Limitations

This exploration focused on local Terraform configuration and provider schema inspection.

### Completed

- Initialized Anthropic Terraform Provider v0.1.0.
- Explored the provider schema using `terraform providers schema -json`.
- Examined Agent and Environment resource definitions.
- Created example Terraform configurations.
- Successfully ran `terraform fmt` and `terraform validate` on the original example configurations.

### Not Performed

- Live authentication against an Anthropic organization.
- Authenticated API interactions.
- Successful Terraform planning.
- Resource creation, modification, or deletion.
- End-to-end deployment or runtime verification.

I attempted `terraform plan`, but it could not be completed because valid organization details and authentication credentials were unavailable.

**Validation note:** The additional built-in tools configuration was incorporated after the original local validation. The expanded configuration has not been independently validated in this exploration.

This repository should therefore be treated as a learning example, not a tested deployment configuration.

## 8. Security Considerations

Before using Terraform configurations with the Anthropic provider:

- Never commit API keys, authentication tokens, or other sensitive credentials.
- Keep Terraform state and saved plan files protected.
- Review the information stored in Terraform state, including agent system instructions and tool configurations.
- Use appropriate credentials and least-privilege access.
- Commit `.terraform.lock.hcl` to keep provider versions consistent across environments.

Refer to Anthropic's [Terraform provider documentation](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform) for additional security guidance.

## 9. Disclaimer

This repository is an independent technical exploration for informational and educational purposes. It is based on publicly available documentation and my own observations. It is not affiliated with, sponsored by, or endorsed by Anthropic, HashiCorp, or any other organization.

The examples are based on Anthropic Terraform Provider v0.1.0 (Public Beta). They have not been verified through live authentication, API interactions, or resource deployment. No live resources were provisioned or modified.

The configurations are shared as learning examples, without guarantees of accuracy, completeness, or suitability for production use. Provider features and configurations may change between releases.

Readers are responsible for reviewing the latest official documentation and independently validating configurations before using them in their environments.

Placeholder organization and model identifiers are used. Never commit API keys, authentication tokens, or other sensitive credentials to this repository.

Anthropic, Claude, Terraform, and related product names are trademarks of their respective owners.

## 10. Official References

1. [Anthropic – Terraform Provider Documentation](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform)
2. [Terraform Registry – Anthropic Provider](https://registry.terraform.io/providers/anthropics/anthropic/latest)
3. [Anthropic – Agent Resource Documentation](https://registry.terraform.io/providers/anthropics/anthropic/latest/docs/resources/beta_agent)
4. [Anthropic – Environment Resource Documentation](https://registry.terraform.io/providers/anthropics/anthropic/latest/docs/resources/beta_environment)
5. [Anthropic – Built-in Agent Tools](https://platform.claude.com/docs/en/managed-agents/tools)
6. [Anthropic – Terraform Provider Authentication](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform/authentication)

---

**Exploring, learning, and sharing along the way.**

*Kartheek Anand*
