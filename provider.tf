provider "oci" {
  config_file_profile = var.conf_file_prof_reg
  #region              = "eu-frankfurt-1"
}

provider "oci" {
  config_file_profile = var.conf_file_prof_reg_home
  #region              = "us-ashburn-1"
  alias = "home"
}
