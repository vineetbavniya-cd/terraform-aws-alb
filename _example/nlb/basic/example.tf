##-----------------------------------------------------------------------------
## nlb module call.
##-----------------------------------------------------------------------------
module "nlb" {
  source = "../../../"

  name                       = "Name-here"
  enable                     = true
  internal                   = false
  load_balancer_type         = "network"
  instance_count             = "count-xxxxxxxxx"
  subnets                    = "subnet-idxxxxxxxxxxxxx"
  target_id                  = "instance-id-xxxxxxxxxx"
  vpc_id                     = "vpc-idxxxxxxxxxxxxxx"
  enable_deletion_protection = false
  with_target_group          = true
  http_tcp_listeners = [
    {
      port               = 80
      protocol           = "TCP"
      target_group_index = 0
    },
    {
      port               = 81
      protocol           = "TCP"
      target_group_index = 0
    },
  ]
  target_groups = [
    {
      backend_protocol = "TCP"
      backend_port     = 80
      target_type      = "instance"
    },
    {
      backend_protocol = "TCP"
      backend_port     = 81
      target_type      = "instance"
    },
  ]

  https_listeners = [
    {
      port               = 443
      protocol           = "TLS"
      target_group_index = 1
      certificate_arn    = "arn-xxxxxxxxxxxxxx"
    },
    {
      port               = 84
      protocol           = "TLS"
      target_group_index = 1
      certificate_arn    = "arn-xxxxxxxxxxxxxx"
    },
  ]
}
