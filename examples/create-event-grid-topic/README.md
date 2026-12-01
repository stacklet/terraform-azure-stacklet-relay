# Create the Event Grid system topic

The onboarding path Stacklet documents. The module creates an Event Grid
Subscription System Topic for the subscription it runs against, along with
everything else listed under Overview in the
[module README](../../README.md).

Every value a deployment has to choose is marked `# <- replace` in `main.tf`.
The block under "Stacklet provided values" carries no per-value marker because
you replace it whole. Those values identify the Stacklet deployment the relay
sends events to, and a real deployment hands them to the customer in a
generated copy of that file.

`main.tf` differs from the file a customer applies in three ways, each
explained in a comment where it occurs. Its `source` is a relative path rather
than the registry address with a pinned `version`, which
[Versioning](../../README.md#versioning) covers. Its `azurerm` provider sets no
`subscription_id`, so it reads `ARM_SUBSCRIPTION_ID` from the environment. It
declares no `azapi` provider at all, leaving the version to the module's own
`required_providers`.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.14.0, < 2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.56 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_azure_relay"></a> [azure\_relay](#module\_azure\_relay) | ../.. | n/a |

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->
