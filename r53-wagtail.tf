resource "aws_route53_zone" "techx_wagtail" {
  name = "techx.wagtail.ukps.digital"

  tags = merge(local.default_tags, {
    "Name" : "techx.wagtail.ukps.digital",
    "Environment" : "prod"
  })
}

resource "aws_route53_record" "techx_wagtail-delegated-zone" {
  zone_id         = aws_route53_zone.ukpsdigital.zone_id
  allow_overwrite = true
  name            = "techx.wagtail"
  ttl             = local.standard_ttl
  type            = "NS"

  records = aws_route53_zone.techx_wagtail.name_servers
}

output "techx_wagtail_zone_id" {
  value = aws_route53_zone.techx_wagtail.zone_id
}

# Delegation for the wagtail staging zone, created in wagtail-instances/staging
# (aws_route53_zone.wagtail_staging) in gds-digitalbackbone-apps-staging (265613950863).
resource "aws_route53_record" "staging_wagtail-delegated-zone" {
  zone_id         = aws_route53_zone.ukpsdigital.zone_id
  allow_overwrite = true
  name            = "staging.wagtail"
  ttl             = local.standard_ttl
  type            = "NS"

  records = [
    "ns-1269.awsdns-30.org.",
    "ns-1625.awsdns-11.co.uk.",
    "ns-416.awsdns-52.com.",
    "ns-1003.awsdns-61.net.",
  ]
}
