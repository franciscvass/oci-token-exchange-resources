# OCI Token exchange grant type

The code here is a demo on how you can use JWT-to-UPST token exchange to securely access OCI services without managing OCI native users or API keys.
This demo as it is works for Github.

It will deploy to your Tenancy the following:

- An Intregrated App
- A Service User
- A Propagation trust
- A Group and a Policy

## prerequisites

- The account used to deploy the above resources should be part of Administrator as it will deploy resources in root compartment (the Group and Policy)
- Deploy the demo in Default Domain. Otherwise you have to change the Policy statement to include the Domain name
- The OCI CLI config file to exists on the machine from where you run the **apply**

## how to deploy the demo

- clone this repo to your local PC (Laptop, VM)
- rename the file _variables.auto.example_ in _variables.auto.tfvars_
- see the section *variable description* to learn about the variables
- fill the variables.auto.tfvars with your appropiate values

- go to the folder _oci_token_exchange_terraform_
- run the below:

```
terraform init
terraform plan
terraform apply
```

## variables descriptions

**conf_file_prof_reg**

This the profile name in your OCI CLI config that point to the region where you will deploy the resources 

**conf_file_prof_reg_home**
This the profile name in your OCI CLI config that point to the home region of your tenancy

**tenancy_ocid**

**compartment_ocid**

**display_name**
The name of Integrated Application you will deploy

**idcs_endpoint**
The API endpoint of your Domain

actor             		= "franciscvass"
user_name           	= "TokenExDemoUsr"
user_display_name   	= "TokenExDemoUsr"
proptrust_name      	= "fvassTokenExDemoPropTrust"
group_name 				= "TokenExDemoGrp"


## known issue

- before you run terraform destroy you must set the App to Inactive.

- github with action
https://github.com/franciscvass/oci_token_exchange/tree/main