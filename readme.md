## Terraform (Use case Digital Ocean)
Terraform is an Infrastructure as Code tool: you write configuration files that describe infrastructure, 
and Terraform creates, changes, and versions that infrastructure for you. 
It works through providers, which are plugins that let Terraform talk to APIs like 
DigitalOcean, AWS, Cloudflare, and others.

### Provider
A provider is the plugin Terraform uses to talk to a service API. For DigitalOcean, 
you use the `digitalocean` provider. Terraform configurations declare required providers 
and then configure them with credentials and provider-specific settings.

### Resource
A resource is a real thing Terraform manages, like a server, firewall, database, or DNS record. 
In DigitalOcean, a Droplet is managed with the `digitalocean_droplet` resource.

### Data source
A data source reads information from existing infrastructure without creating it. 
You use this when you want to look up something that already exists.

### State
Terraform state is Terraform’s record of what it manages. 
It maps your config to real infrastructure and is used during plan/apply.

### Plan
`terraform plan` previews what Terraform will do before it changes anything.

### Apply
`terraform apply` performs the changes and creates or updates the infrastructure.

### Variables
Variables let you avoid hardcoding values like region, server count, or droplet size.

### Outputs
Outputs show useful values after deployment, like IP addresses.

### Module
A module is a reusable Terraform package. You do not need modules on day one, 
but they become useful once your setup grows.

### HCL
Terraform configuration is written in HashiCorp Configuration Language. 
Terraform language is the main interface you use to define resources, fetch data, and express dependencies.

## Terraform Commands
- `terraform init`: Initializes the working directory and installs required providers.
- `terraform fmt`: Formats your files.
- `terraform validate`: Checks syntax and basic correctness.
- `terraform plan`: Shows what will be added, changed, or destroyed.
- `terraform apply`: Executes the changes.
- `terraform apply -parallelism=1`: Only run 1 resource each (one by one).
- `terraform destroy`: Deletes the infrastructure when you no longer need it.
- `terraform state list`: Check project states
- `terraform state rm 'digitalocean_droplet.web[1]'` remove state