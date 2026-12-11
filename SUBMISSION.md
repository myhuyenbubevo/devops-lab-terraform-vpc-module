# Submission

Fork URL: (https://github.com/myhuyenbubevo/devops-lab-terraform-vpc-module)

## Files to commit

- [x] `terraform/` with your root module and `modules/network/`

## Questions

Answer in your own words. Where a question asks for output, paste it in a code block.

### Q1. Paste the plan for adding the `qa` environment. How many resources, which addresses? Then paste the plan for removing it again. Why is `for_each` over a map safer than `count` for this?


**Your answer:**

**Plan for adding `qa`:**
buvo@LAPTOP-HJM98DG3:~/devops-lab-terraform-vpc-module/terraform$ terraform plan
data.external.me: Reading...
data.external.me: Read complete after 2s [id=-]
module.network["dev"].data.aws_availability_zones.available: Reading...
module.network["dev"].aws_vpc.this: Refreshing state... [id=vpc-0978bdb4f167976c1]
module.network["qa"].data.aws_availability_zones.available: Reading...
module.network["staging"].data.aws_availability_zones.available: Reading...
module.network["staging"].aws_vpc.this: Refreshing state... [id=vpc-07fb00bce80dd722e]
module.network["qa"].data.aws_availability_zones.available: Read complete after 0s [id=us-east-1]
module.network["dev"].data.aws_availability_zones.available: Read complete after 0s [id=us-east-1]
module.network["staging"].data.aws_availability_zones.available: Read complete after 0s [id=us-east-1]
module.network["dev"].aws_internet_gateway.this: Refreshing state... [id=igw-0b80435353eac7721]
module.network["staging"].aws_internet_gateway.this: Refreshing state... [id=igw-0f5b4c994d708edd2]
module.network["staging"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0fb83e5a5d80d0593]
module.network["staging"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0289b6e917a5d6a4a]
module.network["dev"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-036a36a968692e701]
module.network["staging"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-067726f410db1a526]
module.network["dev"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0e91230a990161f03]
module.network["staging"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-0d7c546d59eba2caa]
module.network["dev"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-017bdd51ae6a4a9bc]
module.network["dev"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-064a5b57c815e6c61]
module.network["staging"].aws_route_table.public: Refreshing state... [id=rtb-0aa75c66b428fa200]
module.network["dev"].aws_route_table.public: Refreshing state... [id=rtb-0a066b52fd2d75c95]
module.network["staging"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-07394731d8219fff6]
module.network["staging"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-08924311a340f6384]
module.network["dev"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-03e7c541632747d8c]
module.network["dev"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0ea9405ea8098cb15]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the
following symbols:
  + create

Terraform will perform the following actions:

  # module.network["qa"].aws_internet_gateway.this will be created
  + resource "aws_internet_gateway" "this" {
      + arn      = (known after apply)
      + id       = (known after apply)
      + owner_id = (known after apply)
      + region   = "us-east-1"
      + tags     = {
          + "Environment" = "qa"
          + "Name"        = "qa-igw"
        }
      + tags_all = {
          + "Environment" = "qa"
          + "Name"        = "qa-igw"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id   = (known after apply)
    }

  # module.network["qa"].aws_route_table.public will be created
  + resource "aws_route_table" "public" {
      + arn              = (known after apply)
      + id               = (known after apply)
      + owner_id         = (known after apply)
      + propagating_vgws = (known after apply)
      + region           = "us-east-1"
      + route            = [
          + {
              + cidr_block                 = "0.0.0.0/0"
              + gateway_id                 = (known after apply)
                # (12 unchanged attributes hidden)
            },
        ]
      + tags             = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-rt"
        }
      + tags_all         = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-rt"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id           = (known after apply)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1a"] will be created
  + resource "aws_route_table_association" "public" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1b"] will be created
  + resource "aws_route_table_association" "public" {
      + id             = (known after apply)
      + region         = "us-east-1"
      + route_table_id = (known after apply)
      + subnet_id      = (known after apply)
    }

  # module.network["qa"].aws_subnet.private["us-east-1a"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.10.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1a"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1a"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.private["us-east-1b"] will be created
  + resource "aws_subnet" "private" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.11.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = false
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1b"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-private-us-east-1b"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.public["us-east-1a"] will be created
  + resource "aws_subnet" "public" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1a"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.0.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = true
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1a"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1a"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_subnet.public["us-east-1b"] will be created
  + resource "aws_subnet" "public" {
      + arn                                            = (known after apply)
      + assign_ipv6_address_on_creation                = false
      + availability_zone                              = "us-east-1b"
      + availability_zone_id                           = (known after apply)
      + cidr_block                                     = "10.30.1.0/24"
      + enable_dns64                                   = false
      + enable_resource_name_dns_a_record_on_launch    = false
      + enable_resource_name_dns_aaaa_record_on_launch = false
      + id                                             = (known after apply)
      + ipv6_cidr_block                                = (known after apply)
      + ipv6_cidr_block_association_id                 = (known after apply)
      + ipv6_native                                    = false
      + map_public_ip_on_launch                        = true
      + network_firewall_connectivity_type             = (known after apply)
      + owner_id                                       = (known after apply)
      + private_dns_hostname_type_on_launch            = (known after apply)
      + region                                         = "us-east-1"
      + tags                                           = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1b"
        }
      + tags_all                                       = {
          + "Environment" = "qa"
          + "Name"        = "qa-public-us-east-1b"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
      + vpc_id                                         = (known after apply)
    }

  # module.network["qa"].aws_vpc.this will be created
  + resource "aws_vpc" "this" {
      + arn                                  = (known after apply)
      + cidr_block                           = "10.30.0.0/16"
      + default_network_acl_id               = (known after apply)
      + default_route_table_id               = (known after apply)
      + default_security_group_id            = (known after apply)
      + dhcp_options_id                      = (known after apply)
      + enable_dns_hostnames                 = true
      + enable_dns_support                   = true
      + enable_network_address_usage_metrics = (known after apply)
      + id                                   = (known after apply)
      + instance_tenancy                     = "default"
      + ipv6_association_id                  = (known after apply)
      + ipv6_cidr_block                      = (known after apply)
      + ipv6_cidr_block_network_border_group = (known after apply)
      + main_route_table_id                  = (known after apply)
      + network_firewall_association         = (known after apply)
      + owner_id                             = (known after apply)
      + region                               = "us-east-1"
      + tags                                 = {
          + "Environment" = "qa"
          + "Name"        = "qa"
        }
      + tags_all                             = {
          + "Environment" = "qa"
          + "Name"        = "qa"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "my"
        }
    }

Plan: 9 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  ~ vpc_ids = {
      + qa      = (known after apply)
        # (2 unchanged attributes hidden)
    }

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if
you run "terraform apply" now.

**How many resources, which addresses?**
Adding `qa` creates **9 resources** (1 VPC, 1 Internet Gateway, 2 public subnets, 2 private subnets, 1 public route table, and 2 route table associations). All of them are grouped under the module instance address `module.network["qa"]` (e.g., `module.network["qa"].aws_vpc.this`, `module.network["qa"].aws_subnet.public["us-east-1a"]`). The `dev` and `staging` environments are completely untouched.

Plan for removing `qa`:

**Why is `for_each` over a map safer than `count` for this?**
`for_each` identifies each environment by its unique string key (`"dev"`, `"staging"`, `"qa"`) instead of a numeric list position (`[0]`, `[1]`, `[2]`). When an environment is added or removed, the resource addresses of the remaining environments stay identical, so Terraform will never accidentally modify or destroy existing environments.


buvo@LAPTOP-HJM98DG3:~/devops-lab-terraform-vpc-module/terraform$ terraform plan
data.external.me: Reading...
data.external.me: Read complete after 1s [id=-]
module.network["staging"].data.aws_availability_zones.available: Reading...
module.network["dev"].data.aws_availability_zones.available: Reading...
module.network["dev"].aws_vpc.this: Refreshing state... [id=vpc-0978bdb4f167976c1]
module.network["qa"].aws_vpc.this: Refreshing state... [id=vpc-02b993a4ad670b57b]
module.network["staging"].aws_vpc.this: Refreshing state... [id=vpc-07fb00bce80dd722e]
module.network["dev"].data.aws_availability_zones.available: Read complete after 1s [id=us-east-1]
module.network["staging"].data.aws_availability_zones.available: Read complete after 1s [id=us-east-1]
module.network["staging"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0289b6e917a5d6a4a]
module.network["staging"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-0d7c546d59eba2caa]
module.network["staging"].aws_internet_gateway.this: Refreshing state... [id=igw-0f5b4c994d708edd2]
module.network["dev"].aws_internet_gateway.this: Refreshing state... [id=igw-0b80435353eac7721]
module.network["qa"].aws_internet_gateway.this: Refreshing state... [id=igw-008a0fcc938773bae]
module.network["qa"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-097a2bf26f20458bb]
module.network["qa"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0d30881c27b8f8999]
module.network["staging"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-0fb83e5a5d80d0593]
module.network["dev"].aws_subnet.private["us-east-1b"]: Refreshing state... [id=subnet-0e91230a990161f03]
module.network["dev"].aws_subnet.private["us-east-1a"]: Refreshing state... [id=subnet-036a36a968692e701]
module.network["qa"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-0552e1d00dcf4f22e]
module.network["dev"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-017bdd51ae6a4a9bc]
module.network["qa"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-04efbf91560cd8ef9]
module.network["dev"].aws_subnet.public["us-east-1b"]: Refreshing state... [id=subnet-064a5b57c815e6c61]
module.network["staging"].aws_subnet.public["us-east-1a"]: Refreshing state... [id=subnet-067726f410db1a526]
module.network["dev"].aws_route_table.public: Refreshing state... [id=rtb-0a066b52fd2d75c95]
module.network["staging"].aws_route_table.public: Refreshing state... [id=rtb-0aa75c66b428fa200]
module.network["qa"].aws_route_table.public: Refreshing state... [id=rtb-0017104484b991f1b]
module.network["qa"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-0ed5dcfc526935f80]
module.network["dev"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-03e7c541632747d8c]
module.network["dev"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0ea9405ea8098cb15]
module.network["qa"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-0bfc079eba1cf648e]
module.network["staging"].aws_route_table_association.public["us-east-1a"]: Refreshing state... [id=rtbassoc-08924311a340f6384]
module.network["staging"].aws_route_table_association.public["us-east-1b"]: Refreshing state... [id=rtbassoc-07394731d8219fff6]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the
following symbols:
  - destroy

Terraform will perform the following actions:

  # module.network["qa"].aws_internet_gateway.this will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_internet_gateway" "this" {
      - arn      = "arn:aws:ec2:us-east-1:686699774218:internet-gateway/igw-008a0fcc938773bae" -> null
      - id       = "igw-008a0fcc938773bae" -> null
      - owner_id = "686699774218" -> null
      - region   = "us-east-1" -> null
      - tags     = {
          - "Environment" = "qa"
          - "Name"        = "qa-igw"
        } -> null
      - tags_all = {
          - "Environment" = "qa"
          - "Name"        = "qa-igw"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id   = "vpc-02b993a4ad670b57b" -> null
    }

  # module.network["qa"].aws_route_table.public will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table" "public" {
      - arn              = "arn:aws:ec2:us-east-1:686699774218:route-table/rtb-0017104484b991f1b" -> null
      - id               = "rtb-0017104484b991f1b" -> null
      - owner_id         = "686699774218" -> null
      - propagating_vgws = [] -> null
      - region           = "us-east-1" -> null
      - route            = [
          - {
              - cidr_block                 = "0.0.0.0/0"
              - gateway_id                 = "igw-008a0fcc938773bae"
                # (12 unchanged attributes hidden)
            },
        ] -> null
      - tags             = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-rt"
        } -> null
      - tags_all         = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-rt"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id           = "vpc-02b993a4ad670b57b" -> null
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table_association" "public" {
      - id             = "rtbassoc-0bfc079eba1cf648e" -> null
      - region         = "us-east-1" -> null
      - route_table_id = "rtb-0017104484b991f1b" -> null
      - subnet_id      = "subnet-0552e1d00dcf4f22e" -> null
        # (1 unchanged attribute hidden)
    }

  # module.network["qa"].aws_route_table_association.public["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_route_table_association" "public" {
      - id             = "rtbassoc-0ed5dcfc526935f80" -> null
      - region         = "us-east-1" -> null
      - route_table_id = "rtb-0017104484b991f1b" -> null
      - subnet_id      = "subnet-04efbf91560cd8ef9" -> null
        # (1 unchanged attribute hidden)
    }

  # module.network["qa"].aws_subnet.private["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "private" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-097a2bf26f20458bb" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1a" -> null
      - availability_zone_id                           = "use1-az1" -> null
      - cidr_block                                     = "10.30.10.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-097a2bf26f20458bb" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = false -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1a"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1a"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id                                         = "vpc-02b993a4ad670b57b" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.private["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "private" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-0d30881c27b8f8999" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1b" -> null
      - availability_zone_id                           = "use1-az2" -> null
      - cidr_block                                     = "10.30.11.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-0d30881c27b8f8999" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = false -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1b"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-private-us-east-1b"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id                                         = "vpc-02b993a4ad670b57b" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.public["us-east-1a"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "public" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-0552e1d00dcf4f22e" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1a" -> null
      - availability_zone_id                           = "use1-az1" -> null
      - cidr_block                                     = "10.30.0.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-0552e1d00dcf4f22e" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = true -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1a"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1a"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id                                         = "vpc-02b993a4ad670b57b" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_subnet.public["us-east-1b"] will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_subnet" "public" {
      - arn                                            = "arn:aws:ec2:us-east-1:686699774218:subnet/subnet-04efbf91560cd8ef9" -> null
      - assign_ipv6_address_on_creation                = false -> null
      - availability_zone                              = "us-east-1b" -> null
      - availability_zone_id                           = "use1-az2" -> null
      - cidr_block                                     = "10.30.1.0/24" -> null
      - enable_dns64                                   = false -> null
      - enable_lni_at_device_index                     = 0 -> null
      - enable_resource_name_dns_a_record_on_launch    = false -> null
      - enable_resource_name_dns_aaaa_record_on_launch = false -> null
      - id                                             = "subnet-04efbf91560cd8ef9" -> null
      - ipv6_native                                    = false -> null
      - map_customer_owned_ip_on_launch                = false -> null
      - map_public_ip_on_launch                        = true -> null
      - owner_id                                       = "686699774218" -> null
      - private_dns_hostname_type_on_launch            = "ip-name" -> null
      - region                                         = "us-east-1" -> null
      - tags                                           = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1b"
        } -> null
      - tags_all                                       = {
          - "Environment" = "qa"
          - "Name"        = "qa-public-us-east-1b"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
      - vpc_id                                         = "vpc-02b993a4ad670b57b" -> null
        # (5 unchanged attributes hidden)
    }

  # module.network["qa"].aws_vpc.this will be destroyed
  # (because module.network["qa"] is not in configuration)
  - resource "aws_vpc" "this" {
      - arn                                  = "arn:aws:ec2:us-east-1:686699774218:vpc/vpc-02b993a4ad670b57b" -> null
      - assign_generated_ipv6_cidr_block     = false -> null
      - cidr_block                           = "10.30.0.0/16" -> null
      - default_network_acl_id               = "acl-0274f2c28017502ac" -> null
      - default_route_table_id               = "rtb-017343bd4e85aff82" -> null
      - default_security_group_id            = "sg-00504d86f4720ce29" -> null
      - dhcp_options_id                      = "dopt-0d5b6b21a0df85bf4" -> null
      - enable_dns_hostnames                 = true -> null
      - enable_dns_support                   = true -> null
      - enable_network_address_usage_metrics = false -> null
      - id                                   = "vpc-02b993a4ad670b57b" -> null
      - instance_tenancy                     = "default" -> null
      - ipv6_netmask_length                  = 0 -> null
      - main_route_table_id                  = "rtb-017343bd4e85aff82" -> null
      - network_firewall_association         = [] -> null
      - owner_id                             = "686699774218" -> null
      - region                               = "us-east-1" -> null
      - tags                                 = {
          - "Environment" = "qa"
          - "Name"        = "qa"
        } -> null
      - tags_all                             = {
          - "Environment" = "qa"
          - "Name"        = "qa"
          - "lab"         = "terraform-vpc-module"
          - "student"     = "my"
        } -> null
        # (4 unchanged attributes hidden)
    }

Plan: 0 to add, 0 to change, 9 to destroy.

Changes to Outputs:
  ~ vpc_ids = {
      - qa      = "vpc-02b993a4ad670b57b"
        # (2 unchanged attributes hidden)
    }

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if
you run "terraform apply" now.


### Q2. You first wrote `count` for the subnets and then removed the first availability zone. What did the plan want to do to the other subnets, and why? How does `for_each` avoid it?

**Your answer:**

When using `count`, Terraform identifies resources by their numeric list index (`[0]`, `[1]`, `[2]`). Removing the first availability zone (`us-east-1a`) caused the remaining zones (`us-east-1b` and `us-east-1c`) to shift down to indices `[0]` and `[1]`. As a result, Terraform wanted to modify/recreate the resources at `[0]` and `[1]` and destroy the resource at `[2]`.

`for_each` identifies each subnet by a unique string key—the availability zone name itself (e.g., `["us-east-1b"]` instead of `[1]`). When `us-east-1a` is removed, the addresses of the remaining subnets stay unchanged, so Terraform destroys only `["us-east-1a"]` and leaves all other subnets untouched.


### Q3. Paste the output of `./verify.sh`. It must end with **ALL CHECKS PASSED**.

**Your answer:**

buvo@LAPTOP-HJM98DG3:~/devops-lab-terraform-vpc-module$ ./verify.sh
== The module ==
PASS  terraform/modules/network has main.tf, variables.tf and outputs.tf
PASS  variable name has a type and a description
PASS  variable cidr has a type and a description
PASS  variable az_count has a type and a description
PASS  variable enable_nat has a type and a description
PASS  validation blocks on name, cidr and az_count (at least 3)
PASS  enable_nat defaults to false
PASS  subnets use for_each (not count) and cidrsubnet()
PASS  the NAT gateway is conditional (count = var.enable_nat ...)
PASS  outputs: vpc_id, public_subnet_ids and private_subnet_ids
== The root configuration ==
PASS  the module is called once, with for_each over var.environments
PASS  terraform fmt -check is clean
PASS  terraform validate passes
PASS  a CIDR outside /16-/20 is rejected by your validation (try /8)
PASS  no state file, .terraform/ or tfvars committed
PASS  no AWS keys in the repository
== The networks in AWS ==
Your handle (from your IAM user name): my
PASS  exactly two VPCs, for dev and staging (qa was added and removed again)
PASS  dev is 10.10.0.0/16 and staging is 10.20.0.0/16
PASS  dev: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  dev: the public subnets route to the internet gateway, the private ones do not
PASS  staging: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  staging: the public subnets route to the internet gateway, the private ones do not
PASS  no NAT Gateway exists (enable_nat is off)
== Terraform state ==
PASS  the state tracks both environments, and only those
PASS  terraform plan finds nothing to change

ALL CHECKS PASSED (25/25)
### Q4. **Tear down.** Paste the output of `./verify-teardown.sh`. It must end with **TEARDOWN VERIFIED**.

**Your answer:**

buvo@LAPTOP-HJM98DG3:~/devops-lab-terraform-vpc-module$ ./verify-teardown.sh
Checking account 686699774218, region us-east-1
Your handle: my
PASS  no VPC tagged lab=terraform-vpc-module and student=my
PASS  no NAT Gateway tagged lab=terraform-vpc-module and student=my (they bill every hour)
PASS  no Elastic IP tagged lab=terraform-vpc-module and student=my
PASS  no internet gateway tagged lab=terraform-vpc-module and student=my
PASS  no subnet tagged lab=terraform-vpc-module and student=my
PASS  no state file left in terraform/

TEARDOWN VERIFIED (6/6) in account 686699774218