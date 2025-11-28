# OCI Token exchange grant type

The code here is a demo on how you can use JWT-to-UPST token exchange to securely access OCI services without managing OCI native users or API keys.
This demo as it is works for Github.



It will deploy to your Tenancy the following:

- An Intregrated App
- A Service User
- A Propagation trust
- A Group and a Policy


# prerequisites

- The account used to deploy the above resource should be part of Administrator as it will deploy resources in root compartment (the Group and Policy)
- Deploy the demo in Default Domain. Otherwise you have to change the Policy statement to include the Domain name


# how to deploy the demo

- clone this repo to your local PC (Laptop, VM)
- fill the variables.auto.tfvars with your appropiate values

# known issue

- before you run terraform destroy you must set the App to Inactive.

- github with action
https://github.com/franciscvass/oci_token_exchange/tree/main