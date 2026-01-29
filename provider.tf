provider "oci" {
  config_file_profile = var.conf_file_prof_reg
}

provider "oci" {
  config_file_profile = var.conf_file_prof_reg_home
  alias = "home"
}
