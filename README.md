# OCI Token exchange grant type

The code here is a demo on how you can use JWT-to-UPST token exchange to securely access OCI services without managing OCI native users or API keys.
This demo as it is works for Github.

It will deploy into your Tenancy the following:

- An Intregrated App
- A Service User
- A Propagation trust
- A Group and a Policy that grants ONLY the rights to create a VCN

These above are the OCI resources that eventually will be used to exchange JWT to UPST token.

## prerequisites

- The account used to deploy the above resources should be part of Administrator as it will deploy resources in root compartment (the Group and Policy)
- Deploy the demo in Default Domain. Otherwise you have to change the Policy statement to include the Domain name
- The OCI CLI config file to exists on the machine from where you run the **apply**
- This was tested with _Terraform v1.13.4_ and provider _7.24.0_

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
## Output

- the output values will be used in the Github repo that will demonstrate the token exchange 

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

The name of the Integrated Application you will deploy

**idcs_endpoint**

The API endpoint of your Domain.
Go to Identity and security/Domains. 
Choose Default Domain and Domain URL will give you the API endpoint

**actor**

This is the owner of the gitrepo from where you will run the Github Action.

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
