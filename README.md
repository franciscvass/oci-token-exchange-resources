# OCI Token exchange grant type: Exchanging a JSON Web Token for a UPST

The code here will create the required OCI resoures to be able to use OCI token exchange documented [here](https://docs.oracle.com/en-us/iaas/Content/Identity/api-getstarted/json_web_token_exchange.htm#jwt_token_exchange)

It will deploy to your Tenancy the following:

- An Intregrated App
- A Service User
- A Propagation trust
- A Group and a Policy

At the end it will output the required details to be used in a Github Action where auth it's using the token exchange.

*We'll add here the repo that will use GH action to exchange tokens with OCI...*

## prerequisites

- The account used to deploy the above resources should be part of Administrator as it will deploy resources in root compartment (the Group and Policy)
- Deploy the demo in Default Domain. Otherwise you have to change the Policy statement to include the Domain name
- The OCI CLI config file must exists on the machine from where you run the **apply**
- This was tested with _Terraform v1.13.4_ and provider _7.24.0_

## How it works

Esentially the resource **oci_identity_domains_identity_propagation_trust** is responsable to create
the trust between Github and OCI.
In this code we impersonate the Github repo owner (actor) with an OCI service user.

```
impersonation_service_users {
        rule = "actor eq ${var.actor}"
        value = oci_identity_domains_user.this.id 
  }
 ```

for this particular example a service user is created and it's granted ONLY with privs to manage VCN in a compartment.

```
statements     = [
    "Allow group ${var.group_name} to manage virtual-network-family in compartment id ${var.compartment_ocid}",
    "Allow group ${var.group_name} to manage object-family in compartment id ${var.compartment_ocid}",
 ]
```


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
```
__Review the output returned__

If you are happy with the results then apply the configuration:

```
terraform apply
```

## variables descriptions

**conf_file_prof_reg**

This the profile name in your OCI CLI config that point to the region where you will deploy the resources 

**conf_file_prof_reg_home**

This the profile name in your OCI CLI config that point to the home region of your tenancy

**tenancy_ocid**

The ocid of your tenancy

**compartment_ocid**

The ocid of the compartment where the Service User will have the privileges to manage VCN resources.
Please mind this is a demo that evetually will use Github Action to create a VCN. 

**display_name**

The name of Integrated Application you will deploy

**idcs_endpoint**

The API endpoint of your Domain.
Go to Identity and security/Domains. Choose Default Domain and Domain URL will give you the API endpoint

**actor**

This is the owner of the gitrepo from where you will run the Github Action.
This actor (the owner of the Github repo) will be impersonate as an OCI service user.

**user_name**

The Service User name

**user_display_name**

The Service User display name

**proptrust_name**

A Propagation Trust will be created which will map your Github repo owner with Service User.
This is the name of that Propagation Trust

**group_name** 

A Group will be created and SErvice User will be attached to it.
This is the name of that group 				


## known issue

- before you run terraform destroy you must set the App to Inactive.
- the details of OCI propagation trust misses info about impersonation rules. You can see these however in state file or if you output the reource after creation in terraform