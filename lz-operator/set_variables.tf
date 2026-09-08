locals {
  regions = {
    "ap-osaka-1" = "kix",
    "ap-tokyo-1" = "nrt"
  }

  region            = var.region
  region_short_name = local.regions[var.region]

  selected_operation_key = (
    var.workflow_step != null && var.workflow_step != "" && var.network_hub_model != null && var.network_hub_model != ""
    ? "${var.operation_type}:${var.workflow_step}:${var.network_hub_model}"
    : var.deploy_cross_region_resources == false
    ? "${var.operation_type}:Regional"
    : var.operation_type
  )

  oci_configuration_objects = lookup({
    "New Project" = [
      "workload-extensions/project/cross-region/oneoe_iam_project.json.tftpl",
      "workload-extensions/project/regional/oneoe_network_hub_e_project.json.tftpl"
    ]
    "New Project:Regional" = [
      "workload-extensions/project/regional/oneoe_network_hub_e_project.json.tftpl"
    ]    
    "Landing Zone Regional Expansion:Step 1:Hub E" = [
      "blueprints/one-oe/regional/oneoe_network_hub_e.json.tftpl",
      "blueprints/one-oe/regional/oneoe_security_cis1_pre_regional.json",
      "blueprints/one-oe/regional/oneoe_observability_cis1_pre_regional.json"
    ]
    "Landing Zone Regional Expansion:Step 2:Hub E" = [
      "blueprints/one-oe/regional/oneoe_network_hub_e.json.tftpl",
      "blueprints/one-oe/regional/oneoe_security_cis1_regional.json",
      "blueprints/one-oe/regional/oneoe_observability_cis1_regional.json"
    ]
    "New OKE on Platform" = [
      "workload-extensions/oke/cross-region/oke_identity.json",
      "workload-extensions/oke/cross-region/oke_governance.json",
      "workload-extensions/oke/regional/oke_network.json.tftpl"
    ]
    "New OKE on Platform:Regional" = [
      "workload-extensions/oke/regional/oke_network.json.tftpl"
    ]    
  }, local.selected_operation_key, [])

  oci_dependency_objects = lookup({
    "New Project" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json",
      "runtime/one-oe/${local.home_region}/output/identity_domains_output.json",
      "runtime/one-oe/${local.region}/output/network_output.json"
    ]
    "New Project:Regional" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json",
      "runtime/one-oe/${local.home_region}/output/identity_domains_output.json",
      "runtime/one-oe/${local.region}/output/network_output.json",
      "runtime/project/${var.project_name}/${local.home_region}/output/compartments_output.json"
    ]    
    "Landing Zone Regional Expansion:Step 1:Hub E" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json"
    ]
    "Landing Zone Regional Expansion:Step 2:Hub E" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json"
    ]
    "New OKE on Platform" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json",
      "runtime/one-oe/${local.region}/output/network_output.json"
    ]
    "New OKE on Platform:Regional" = [
      "runtime/one-oe/${local.home_region}/output/compartments_output.json",
      "runtime/one-oe/${local.region}/output/network_output.json"
    ]    
  }, local.selected_operation_key, [])

  oci_object_prefix = lookup({
    "New Project"                     = "runtime/project/${var.project_name}/${local.region}/output"
    "Landing Zone Regional Expansion" = "runtime/one-oe/${local.region}/output"
    "New OKE on Platform"             = "runtime/platform/oke/${local.region}/output"
  }, var.operation_type, [])

  oci_object_prefix_for_cross_region = lookup({
    "New Project"                     = "runtime/project/${var.project_name}/${local.home_region}/output"
    "New OKE on Platform"             = "runtime/platform/oke/${local.home_region}/output"
  }, var.operation_type, [])    
}