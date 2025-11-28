output "app_name" {
  value = oci_identity_domains_app.this.display_name
}

output "idcs_endpoint" {
  value = oci_identity_domains_app.this.idcs_endpoint
}

output "client_id" {
  value = oci_identity_domains_app.this.name
}

output "client_secret" {
  value = oci_identity_domains_app.this.client_secret
}

output "app_ocid" {
  value = oci_identity_domains_app.this.ocid
}

output "user_name" {
  value = oci_identity_domains_user.this.display_name
}

output "user_ocid" {
  value = oci_identity_domains_user.this.ocid
}

output "user_id" {
  value = oci_identity_domains_user.this.id
}

output "group_name" {
  value = oci_identity_domains_group.this.display_name
}





