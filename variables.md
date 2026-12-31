# APP-870 Terraform Cloud workspace variables

Use this guide with the Hearsay Social coding standards alignment branch based on the uploaded client revision `1826560`. In each Terraform Cloud workspace, open **Variables → Terraform variables** and set the following values, preserving any existing intentional workspace overrides.

## Required variables

| Variable | DEV | QA | PROD | STAGE |
|---|---|---|---|---|
| `appid` | APP-870 | APP-870 | APP-870 | APP-870 |
| `lob` | clientprosvs | clientprosvs | clientprosvs | clientprosvs |
| `env` | dev | qa | prod | stage |
| `tags` | Existing DEV tag map | Existing QA tag map | Existing PROD tag map | Confirm approved STAGE tag map |

The STAGE entries in the Terraform configuration are empty placeholders. STAGE requires its own approved security group names, network and deployment inputs before use.

The newly required workspace inputs are `appid` and `lob`. Their values above are the previous Terraform defaults. The `env` and `tags` inputs were already required.

## HCL examples by environment

The following examples show the required root variables in Terraform HCL. In Terraform Cloud, enter each variable separately under **Terraform variables**. Enter the three string values without quotation marks when HCL is disabled. Enable HCL for the `tags` variable and enter the existing workspace tag map, including its additional approved keys.

### DEV

```hcl
appid = "APP-870"
lob   = "clientprosvs"
env   = "dev"
```

Example `tags` value, if these tag keys are already used in DEV.

```hcl
{
  env     = "dev"
  app_env = "dev"
  lob     = "clientprosvs"
}
```

### QA

```hcl
appid = "APP-870"
lob   = "clientprosvs"
env   = "qa"
```

Example `tags` value, if these tag keys are already used in QA.

```hcl
{
  env     = "qa"
  app_env = "qa"
  lob     = "clientprosvs"
}
```

### PROD

```hcl
appid = "APP-870"
lob   = "clientprosvs"
env   = "prod"
```

Example `tags` value, if these tag keys are already used in PROD.

```hcl
{
  env     = "prod"
  app_env = "prod"
  lob     = "clientprosvs"
}
```

### STAGE

```hcl
appid = "APP-870"
lob   = "clientprosvs"
env   = "stage"
```

STAGE remains a deployment placeholder. Confirm its tags and deployment inputs before using this configuration.

### Optional Terraform Cloud organization

The code already supplies the following default.

```hcl
tf_org = "NYL-PROD"
```

## Tags

Set `tags` as a Terraform variable with **HCL enabled**. Retain the existing map for each corresponding environment, including its application, migration and operational tags. The current Hearsay code has no default tag map and the actual client workspace values have not been supplied for this guide.

If the existing map contains the following tags, retain the corresponding values for each environment.

| AWS tag | DEV | QA | PROD |
|---|---|---|---|
| `env` | dev | qa | prod |
| `app_env` | dev | qa | prod |
| `lob` | clientprosvs | clientprosvs | clientprosvs |

Confirm any additional tag keys and values against the existing workspace or applicable variable sets. Preserve their scope and review any changes.

The AWS provider sets the `appid` tag from the root variable. The EC2 module call generates `Name` and `TerraformResourceName` from the instance name. The shared `tags` map is passed to the EC2 and security group modules.

## Variables with code defaults

| Variable | Default or purpose |
|---|---|
| `tf_org` | NYL-PROD. Constant input available during Terraform initialization. |
| `green_instances` | Existing per-environment instance configuration, including monitoring defaulting to false. |
| `security_group_name_prefixes` | Existing security group name prefixes by environment. |
| `hearsay_cidrs` | Existing Hearsay source CIDRs by environment. |
| `hearsay_cidrs_2` | Existing secondary Hearsay CIDRs by environment. |
| `hearsay_winrm_cidrs` | Existing WinRM source CIDRs by environment. |
| `hearsay_winrm_tls_cidrs` | Existing WinRM TLS source CIDRs by environment. |
| `vpc_access_https_cidrs` | Existing VPC HTTPS source CIDRs by environment. |

Keep any existing intentional overrides for these variables. Otherwise, their code defaults apply.

## Workspace verification

- Set the workspace Terraform version to 1.15.1 or newer.
- Confirm the workspace has its existing state and AWS credentials for the selected environment.
- If the CyberArk rollout was already applied, expect no further CyberArk rule additions. Otherwise, the included RDP update adds 14 rules in DEV and QA and zero in PROD.
- Review the complete Terraform plan for unintended resource creations, replacements, deletions, and tag or IAM changes before applying.
