# Terraform Module Examples

This document provides a comprehensive example of how to use the Terraform module to configure AWS resources for an Aurora cluster with associated services.

## Example: Complete Aurora Cluster Configuration

```hcl
module "aurora_cluster" {
  source = "./path-to-your-module"

  # Required Inputs
  cluster_identifier = "example-cluster"
  master_username    = "admin"
  master_password    = "supersecurepassword"
  engine             = "aurora-mysql"
  engine_version     = "8.0.mysql_aurora.3.07.0"

  # Optional Inputs
  availability_zones        = ["us-west-2a", "us-west-2b"]
  backup_retention_period   = 7
  deletion_protection       = true
  enable_db_proxy           = true
  enable_dms_endpoints      = true
  db_cluster_instance_class = "db.r5.large"
  vpc_security_group_ids    = ["sg-0123456789abcdef0"]
  db_subnet_group_name      = "aurora-subnet-group"
}

module "aurora_proxy_setup" {
  source = "./path-to-your-module"

  cluster_identifier = "example-cluster"
  enable_db_proxy    = true

  proxy_auth_scheme            = "SECRETS"
  proxy_auth_secret_arn        = "arn:aws:secretsmanager:us-west-2:123456789012:secret:example-secret"
  proxy_vpc_security_group_ids = ["sg-0123456789abcdef0"]
  proxy_idle_client_timeout    = 1800

  # Additional Proxy Endpoint Configuration
  proxy_writer_endpoint_tags = {
    Environment = "production"
  }
}

module "dms_endpoints" {
  source = "./path-to-your-module"

  enable_dms_endpoints = true

  dms_engine_name                 = "aurora"
  dms_ssl_mode                    = "require"
  dms_database_name               = "exampledb"
  dms_certificate_arn             = "arn:aws:acm:us-west-2:123456789012:certificate/abc12345"
  dms_kms_key_id                  = "arn:aws:kms:us-west-2:123456789012:key/xyz12345"
  dms_extra_connection_attributes = "heartbeatInterval=10;sslmode=require"
}

module "aurora_activity_stream" {
  source = "./path-to-your-module"

  cluster_identifier               = "example-cluster"
  enable_db_activity_stream        = true
  activity_stream_mode             = "async"
  event_subscription_name          = "rds-event-sub"
  event_subscription_sns_topic_arn = "arn:aws:sns:us-west-2:123456789012:rds-events"
  event_subscription_categories    = ["availability", "deletion", "failover"]
}
