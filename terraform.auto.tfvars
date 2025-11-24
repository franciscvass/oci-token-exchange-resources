
based_on_template = {
  value         = "CustomWebAppTemplateId"
  well_known_id = "CustomWebAppTemplateId"
}

client_ip_checking = "anywhere"
client_type        = "confidential"

schemas = [
  "urn:ietf:params:scim:schemas:oracle:idcs:App",
  "urn:ietf:params:scim:schemas:oracle:idcs:extension:OCITags",
]

trust_scope    = "Explicit"
allowed_scopes = []

#### user

user_active         = true

user_schemas = [
  "urn:ietf:params:scim:schemas:core:2.0:User",
  "urn:ietf:params:scim:schemas:oracle:idcs:extension:userState:User",
  "urn:ietf:params:scim:schemas:oracle:idcs:extension:OCITags",
  "urn:ietf:params:scim:schemas:oracle:idcs:extension:mfa:User",
  "urn:ietf:params:scim:schemas:oracle:idcs:extension:user:User",
]

#### prop trust

proptrust_schemas       = ["urn:ietf:params:scim:schemas:oracle:idcs:IdentityPropagationTrust"]
type                    = "JWT"
# mind these are for Github
issuer                  = "https://token.actions.githubusercontent.com"
public_key_endpoint     = "https://token.actions.githubusercontent.com/.well-known/jwks"

## group

