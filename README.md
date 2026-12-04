
## Command
- Format terraform code
    terraform fmt
    terraform init
    terraform plan
    terraform apply
    terraform apply -auto-approve
    terraform destroy

## variables

## specify var file
terraform plan -var-file="testing.tfvars"

## Command Line
 terraform state list: liste all resource specific managed resource
 terraform state show aws_vpc.vpc-primary: get more information about a specific resource
 terraform output output_name: get value of output_name

## Understanding and Mnanaging terraform state
  terraform state is seeing as terraform memory

  ### Terraform state
  Terraform state is a file that tracks the resources managed by theis Ids
  ### Why we need it

### Rmonte backend state teeraform
   - not have state file local
      * setup backend in terraform block
      *  **terraform init**
   - already have a state file (we need to delete it after moving it on remote backend s3)
     * setup backend in terraform block
     *  **terraform init-migrate-state**
   - Unlock file
     terraform force-unlock number-lock-file

### Why we Inspect terraform State
   - terraform state list: list all resource in the current state
   - terraform mv: move resource
   - terraform rm remove resource
   - terraform state show resource: show details about a specific state

### refractor-code-dynamic-reusable
   - variable: get reusable data from one place for 
   - functions: to transform data reusable
   - interpolation
   - datasource to grab data forn existing infra

### Using locals to avoid Code duplication
   - Centralized logic once and use it everywhere
     locals {
        key = "value"
     }
     access it: local.key
   - clearer code
   - less risk
   - Use merge: merge a value to anothe to get a map locally
       tags = merge (
        local.tags,{
        Name = "${local.name_prefix}public-subnet-us-east-1a"
        Tier = "public"
      })

### Using count and for_each

### Rename resource (moved)
   - rename resource to module
   - rename resource(moved)
   - undo 
   remove all modifications and get back old version 

   moved {
      from = module.network.aws_subnet.app
      to = aws_subnet.app
   }

### Remove resource and infra stop tracking resource in state
   - remove resource first in a configuration
   - then write removed block
   removed {
      from = resource_in_state
      lifecycle {
         destroy = true # destroy it in real-world infra
         ```destroy = false don't remove in real-world infra after remove resource state```
      } 
   }

### import resource wit import
   - command line
   - remove first resource with removed or untracking existing infra
   - Import resource
       * configure resource first
       * import by cmd line
      terraform import aws_subnet.app "subnet-0252438e4bec85dfa"  
   - import block
   import {
         to = aws_subnet.app
         id = "subnet-0252438e4bec85dfa"
      }
   - import when we don't know the configuration of resource
    import {
         to = resource_name_in_state
         id = resource_id  
      }
      * terraform plan -generate-config-out=generated.tf
      * modify config resource
      * terraform plan
      * terraform apply to import resource to state terraform

### Module
    
   