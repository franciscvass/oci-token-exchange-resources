# OCI Token exchange grant type

The code here is a demo on how you can use JWT-to-UPST token exchange to securely access OCI services without managing OCI native users or API keys.
This demo as it is works for Github.



It will deploy to your Tenancy the following:

- An App
- A service User
- A propagation trust
- A group and a Policy

After these are deployed you will have to update some Github Action secrets and variables in this repo and manually invoke the Action "Run Terraform with token exchange" from this repo.
The above action will create a VCN in you Compartment.

# prerequisites

- A bucket in the compartment in the region where you will run the demo.
- The account used to deploy the above resource should be part of Administrator as it will deploy resources in root compartment
- Deploy the demo in Default Domain


# how to deploy the demo

- clone this repo to your local PC (Laptop, VM)
- fill the variables.auto.tfvars with your appropiate values

# known issue

- before terraform destroy set the App to Inactive


