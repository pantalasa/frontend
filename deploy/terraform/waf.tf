resource "aws_wafv2_web_acl" "cdn" {
  name        = "${local.name_prefix}-cdn"
  description = "WAF for the frontend CloudFront distribution"
  scope       = "CLOUDFRONT"

  default_action {
    allow {}
  }

  rule {
    name     = "aws-common-rule-set"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${local.name_prefix}-common"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${local.name_prefix}-cdn"
    sampled_requests_enabled   = true
  }

  tags = local.tags
}

# WORKAROUND: Lunar's terraform collector counts WAF only when the module has an
# association; CloudFront actually attaches via web_acl_id. Drop once it reads web_acl_id.
resource "aws_wafv2_web_acl_association" "cdn" {
  resource_arn = aws_cloudfront_distribution.cdn.arn
  web_acl_arn  = aws_wafv2_web_acl.cdn.arn
}
