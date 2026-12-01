# Copyright 2026 Stacklet
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# SPDX-License-Identifier: Apache-2.0

# For a subscription that already has an Event Grid Subscription System Topic,
# which the module attaches to rather than creating a second. Supplying one
# carries consequences a destroy does not undo. See README.md beside this file.

# The caller declares the Terraform and provider versions, as a real caller
# would, matching what the module supports. Terraform intersects these with the
# module's own constraints, so a module change that moves azurerm to a new major
# conflicts here rather than reaching a caller who copied this file. An in-major
# floor raise still resolves, so this is a backstop, not a tripwire.
terraform {
  required_version = ">= 1.14.0, < 2.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.56"
    }
  }
}

provider "azurerm" {
  features {}

  # subscription_id is omitted so this reads ARM_SUBSCRIPTION_ID. Set it here
  # instead to pin this to one subscription.
}

# azapi is not declared here: like azurerm above, it reads ARM_SUBSCRIPTION_ID
# from the environment, and the module's own required_providers governs its
# version. Declare it explicitly when you pin subscriptions or use provider
# aliases, as the module README's usage shows.

module "azure_relay" {
  # Relative so this repo's own lint validates against the working tree. A real
  # caller sets source = "stacklet/stacklet-relay/azure" and pins version; see
  # Versioning in the module README.
  source = "../.."

  prefix                  = "example" # <- replace
  resource_group_location = "East US" # <- replace

  # Unlike the values above, these have no sensible stand-in: the module
  # looks the topic up by exactly this name and resource group. Both default
  # to null, and omitting both is valid, but that is the other example.
  event_grid_topic_name           = "example-topic"    # <- replace
  event_grid_topic_resource_group = "example-topic-rg" # <- replace

  # Stacklet provided values. Replace this whole block with the one Stacklet
  # generates for your deployment rather than editing the values by hand.
  aws_target_partition = "aws"
  aws_target_account   = "123456789012"
  aws_target_region    = "us-east-1"
  aws_target_role_name = "example-azure-relay"
  aws_target_event_bus = "example-azure-relay"
  aws_target_prefix    = "example"
}
