
resource "aws_cloudwatch_metric_alarm" "web_server_cpu" {
  alarm_name          = "terraform-portfolio-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alert when web server CPU utilization exceeds 80%"

  alarm_actions = [aws_sns_topic.cpu_alerts.arn]

  dimensions = {
    InstanceId = module.webserver.web_server_id
  }

  tags = {
    Project = "AWS-Terraform-Portfolio"
  }
}

resource "aws_sns_topic" "cpu_alerts" {
  name = "terraform-portfolio-cpu-alerts"
}

resource "aws_sns_topic_subscription" "email_alerts" {
  topic_arn = aws_sns_topic.cpu_alerts.arn
  protocol  = "email"
  endpoint  = "terrymahederjob@gmail.com"
}

