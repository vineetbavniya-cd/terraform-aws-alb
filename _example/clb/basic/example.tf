##-----------------------------------------------------------------------------
## clb module call.
##-----------------------------------------------------------------------------
module "clb" {
  source = "../../../"

  name               = "Name-here"
  load_balancer_type = "classic"
  clb_enable         = true
  internal           = true
  vpc_id             = "vpc-idxxxxxxxxxxxx"
  target_id          = "instance-id-xxxxxxxxxxxxx"
  subnets            = "subnet-id-xxxxxxxxxxxxxx"
  with_target_group  = true
  listeners = [
    {
      lb_port            = 22000
      lb_protocol        = "TCP"
      instance_port      = 22000
      instance_protocol  = "TCP"
      ssl_certificate_id = null
    },
    {
      lb_port            = 4444
      lb_protocol        = "TCP"
      instance_port      = 4444
      instance_protocol  = "TCP"
      ssl_certificate_id = null
    }
  ]
  health_check_target              = "TCP:4444"
  health_check_timeout             = 10
  health_check_interval            = 30
  health_check_unhealthy_threshold = 5
  health_check_healthy_threshold   = 5
}
