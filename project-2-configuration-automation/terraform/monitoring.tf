resource "aws_cloudwatch_metric_alarm" "high_memory" {
  alarm_name          = "project-2-high-memory"
  alarm_description   = "EC2 memory utilization exceeds 80 percent"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "mem_used_percent"
  namespace           = "Portfolio/Project2"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
  alarm_actions       = ["arn:aws:sns:us-east-2:292879790123:terraform-portfolio-cpu-alerts"]

  dimensions = {
    InstanceId = aws_instance.ansible_target.id
  }

  tags = {
    Project = "Cloud-DevOps-Portfolio"
  }
}

resource "aws_cloudwatch_metric_alarm" "high_disk" {
  alarm_name          = "project-2-high-disk"
  alarm_description   = "EC2 disk utilization exceeds 85 percent"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "disk_used_percent"
  namespace           = "Portfolio/Project2"
  period              = 60
  statistic           = "Average"
  threshold           = 85
  treat_missing_data  = "missing"
  alarm_actions       = ["arn:aws:sns:us-east-2:292879790123:terraform-portfolio-cpu-alerts"]

  dimensions = {
    InstanceId = aws_instance.ansible_target.id
    device     = "nvme0n1p1"
    fstype     = "ext4"
    path       = "/"
  }

  tags = {
    Project = "Cloud-DevOps-Portfolio"
  }
}
