# Copyright (c) 2024 Oracle and/or its affiliates.
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl.

variable "tenancy_ocid" {
  type    = string
  default = null
}
variable "user_ocid" {
  type    = string
  default = null
}
variable "fingerprint" {
  type    = string
  default = null
}
variable "private_key_path" {
  type    = string
  default = null
}
variable "private_key_password" {
  type    = string
  default = null
}
variable "region" {
  type    = string
  default = null
}
variable "github_token" {
  type    = string
  default = null
}
variable "github_base_url" {
  type        = string
  default     = null
  description = "GitHub base API endpoint. Required when working with GitHub Enterprise. The value must end with a slash. E.g. https://example.com/"
}

variable "github_file_prefix" {
  type    = string
  default = null
}

variable "input_config_files_urls" {
  type        = list(string)
  default     = null
  description = "List of URLs that point to the JSON configuration files."
}

# variable "dependency_files_urls" {
#   type        = list(string)
#   default     = null
#   description = "List of URLs that point to files containing dependencies expressed in the input config files."
# }

variable "save_output" {
  type        = bool
  default     = true
  description = "Whether to save the module output. This is typically done when the output is used as the input to another module."
}

variable "output_format" {
  type        = string
  default     = "json"
  description = "The output files format. Valid values are \"json\" and \"yaml\" (or \"yml\")."
  validation {
    condition     = lower(trimspace(var.output_format)) == "json" || lower(trimspace(var.output_format == "yaml")) || lower(trimspace(var.output_format)) == "yml"
    error_message = "Invalid value provided for output_format variable: valid values are \"json\", \"yaml\" or \"yml\"."
  }
}

#variable "oci_object_prefix" {
#  type        = string
#  default     = null
#  description = "The OCI object prefix. Use this to organize the output and avoid overwriting when you run multiple instances of this stack. The object name is appended to the provided prefix, like oci_object_prefix/object_name."
#}

variable "configuration_source" {
  type        = string
  default     = "ocibucket"
  description = "The source where configuration files are pulled from."
}
variable "oci_configuration_bucket" {
  type        = string
  default     = "oci-landing-zone-runtime-bucket"
  description = "The OCI Object Storage bucket where Landing Zone configuration files are kept."
}
#variable "oci_configuration_objects" {
#  type        = list(string)
#  default     = null
#  description = "The OCI Object Storage objects containing the Landing Zone configurations."
#}
#variable "oci_dependency_objects" {
#  type        = list(string)
#  default     = null
#  description = "The OCI Object Storage objects containing stack dependencies."
#}

variable "github_configuration_repo" {
  type    = string
  default = null

  validation {
    condition     = var.github_configuration_repo != null ? strcontains(var.github_configuration_repo, "/") : true
    error_message = "Github repository is expected in format organization/repository or user/repository"
  }
}
variable "github_configuration_branch" {
  type    = string
  default = null
}
variable "github_configuration_files" {
  type    = list(string)
  default = null
}
variable "github_dependency_files" {
  type        = list(string)
  default     = null
  description = "The GitHub files containing stack dependencies."
}
variable "url_dependency_source" {
  type    = string
  default = ""
}

variable "url_dependency_source_oci_bucket" {
  type    = string
  default = null
}

variable "url_dependency_source_oci_objects" {
  type    = list(string)
  default = null
}

variable "url_dependency_source_github_token" {
  type    = string
  default = null
}

variable "url_dependency_source_github_repo" {
  type    = string
  default = null
}

variable "url_dependency_source_github_branch" {
  type    = string
  default = null
}

variable "url_dependency_source_github_dependency_files" {
  type    = list(string)
  default = null
}

variable "local_config_file_paths" {
  type        = list(string)
  description = "List of local configuration files in JSON or YAML format."
  default     = []
}

variable "output_folder_path" {
  type        = string
  description = "The path to the output folder for input configuration files."
  default     = null
}

variable "local_dependency_file_paths" {
  type        = list(string)
  description = "List of local dependency files in JSON format."
  default     = []
}

# Operation Type
variable "operation_type" {
  type    = string
  default = null
}
variable "workflow_step" {
  type    = string
  default = ""
}

# New Project
variable "project_name" {
  type    = string
  default = "proj1"
}
variable "project_display_name" {
  type    = string
  default = "Project 1"
}

#
variable "network_hub_model" {
  type    = string
  default = "Hub E"
}

# Hub
variable "hub_vcn_cidr" {
  type    = string
  default = "10.1.0.0/21"
}
variable "hub_lb_subnet_cidr" {
  type    = string
  default = "10.1.0.0/24"
}
variable "hub_mgmt_subnet_cidr" {
  type    = string
  default = "10.1.1.0/24"
}
variable "hub_monitoring_subnet_cidr" {
  type    = string
  default = "10.1.2.0/24"
}
variable "hub_dns_subnet_cidr" {
  type    = string
  default = "10.1.3.0/24"
}
variable "bastion_private_endpoint_cidr" {
  type    = string
  default = "10.1.1.123/32"
}

# Prod
variable "prod_vcn_cidr" {
  type    = string
  default = "10.1.64.0/21"
}
variable "prod_web_subnet_cidr" {
  type    = string
  default = "10.1.64.0/24"
}
variable "prod_app_subnet_cidr" {
  type    = string
  default = "10.1.65.0/24"
}
variable "prod_db_subnet_cidr" {
  type    = string
  default = "10.1.66.0/24"
}
variable "prod_infra_subnet_cidr" {
  type    = string
  default = "10.1.67.0/24"
}

# OKE platform
variable "prod_oke_vcn_cidr" {
  type    = string
  default = "10.0.80.0/20"
}
variable "prod_oke_pods_subnet_cidr" {
  type    = string
  default = "10.0.80.0/21"
}
variable "prod_oke_workers_subnet_cidr" {
  type    = string
  default = "10.0.88.0/23"
}
variable "prod_oke_internal_lb_subnet_cidr" {
  type    = string
  default = "10.0.90.0/26"
}
variable "prod_oke_control_plane_subnet_cidr" {
  type    = string
  default = "10.0.90.64/29"
}

# PreProd
variable "preprod_vcn_cidr" {
  type    = string
  default = "10.1.128.0/21"
}
variable "preprod_web_subnet_cidr" {
  type    = string
  default = "10.1.128.0/24"
}
variable "preprod_app_subnet_cidr" {
  type    = string
  default = "10.1.129.0/24"
}
variable "preprod_db_subnet_cidr" {
  type    = string
  default = "10.1.130.0/24"
}
variable "preprod_infra_subnet_cidr" {
  type    = string
  default = "10.1.131.0/24"
}
variable "deploy_cross_region_resources" {
  type        = bool
  default     = true
  description = "The region for deployment of regional resources. IAM cross-region resources are transparently deployed through the tenancy home region. Once they have been deployed, they do not need to be redeployed when provisioning resources in another region."
}
