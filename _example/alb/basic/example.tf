##-----------------------------------------------------------------------------
## alb module call.
##-----------------------------------------------------------------------------
module "alb" {
  source = "../../../"

  name                       = "Put_Name"
  enable                     = true
  internal                   = true
  load_balancer_type         = "application"
  
  instance_count             = "x_value"
  subnets                    = "subnet-idxxxxxxxxxxxx"
  target_id                  = "in-idxxxxxxxxxxxxx"
  vpc_id                     = "vpc-idxxxxxxxxxxx"
  allowed_ip                 = ["vpc-cidr"]
  allowed_ports              = [3306]
  listener_certificate_arn   = "arn-xxxxxxxxx"
  enable_deletion_protection = false
  with_target_group          = true
  https_enabled              = true
  http_enabled               = true
  https_port                 = 443
  listener_type              = "forward"
  target_group_port          = 80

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
  https_listeners = [
    {
      port               = 443
      protocol           = "TLS"
      target_group_index = 0
      certificate_arn    = "arn-xxxxxxxxxx"
    },
    {
      port               = 84
      protocol           = "TLS"
      target_group_index = 0
      certificate_arn    = "arn-xxxxxxxxx"
    },
  ]

  target_groups = [
    {
      backend_protocol     = "HTTP"
      backend_port         = 80
      target_type          = "instance"
      deregistration_delay = 300
      health_check = {
        enabled             = true
        interval            = 30
        path                = "/"
        port                = "traffic-port"
        healthy_threshold   = 3
        unhealthy_threshold = 3
        timeout             = 10
        protocol            = "HTTP"
        matcher             = "200-399"
      }
    }
  ]

  extra_ssl_certs = [
    {
      https_listener_index = 0
      certificate_arn      = "arn-xxxxxxxxxxxx"
    }
  ]
}
