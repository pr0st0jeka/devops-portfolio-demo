# Scheduled scaling for non-production environments.
# Scales node group down to 0 at night and on weekends, back up on weekday mornings.
# This alone accounted for a significant chunk of the cost savings in the
# original case study — staging infra doesn't need to run 24/7.

resource "aws_autoscaling_schedule" "scale_down_night" {
  count                  = var.environment != "production" ? 1 : 0
  scheduled_action_name  = "${var.project_name}-scale-down-night"
  min_size               = 0
  max_size               = 0
  desired_capacity       = 0
  recurrence             = "0 20 * * 1-5" # 20:00 UTC, weekdays
  autoscaling_group_name = module.eks.eks_managed_node_groups["default"].node_group_autoscaling_group_names[0]
}

resource "aws_autoscaling_schedule" "scale_up_morning" {
  count                  = var.environment != "production" ? 1 : 0
  scheduled_action_name  = "${var.project_name}-scale-up-morning"
  min_size               = var.node_min_size
  max_size               = var.node_max_size
  desired_capacity        = var.node_desired_size
  recurrence             = "0 7 * * 1-5" # 07:00 UTC, weekdays
  autoscaling_group_name = module.eks.eks_managed_node_groups["default"].node_group_autoscaling_group_names[0]
}
