################################################################################
#####   Aurora Cluster (aws_rds_cluster)
################################################################################

resource "aws_rds_cluster" "cluster" {
  
  # Identifiers
  cluster_identifier = var.cluster_identifier
  database_name      = var.database_name

  # Credentials
  master_username             = var.master_username
  master_password             = local.master_password
  manage_master_user_password = local.manage_master_user_password

  # Configs
  apply_immediately   = var.apply_immediately
  deletion_protection = var.deletion_protection

  # AWS Managed Active Directory Domain (Generally not used)
  domain               = var.domain
  domain_iam_role_name = var.domain_iam_role_name

  # Engine Versions
  engine                      = var.engine
  engine_version              = var.engine_version
  engine_mode                 = var.engine_mode
  allow_major_version_upgrade = var.allow_major_version_upgrade

  # Serverless
  enable_http_endpoint = var.enable_http_endpoint

  dynamic "serverlessv2_scaling_configuration" {
    for_each = var.database_type == "serverless-v2" ? [1] : []
    content {
      min_capacity = var.serverless_v2_scaling_min_capacity
      max_capacity = var.serverless_v2_scaling_max_capacity
    }
  }

  dynamic "scaling_configuration" {
    for_each = var.database_type == "serverless" ? [1] : []
    content {
      auto_pause               = var.serverless_scaling_auto_pause
      min_capacity             = var.serverless_scaling_min_capacity
      max_capacity             = var.serverless_scaling_max_capacity
      seconds_until_auto_pause = var.serverless_scaling_seconds_until_auto_pause
      timeout_action           = var.serverless_scaling_timeout_action
    }
  }

  # Cluster
  enable_global_write_forwarding = var.enable_global_write_forwarding
  global_cluster_identifier      = var.global_cluster_identifier
  source_region                  = var.source_region

  # Networking
  availability_zones     = var.availability_zones
  network_type           = var.network_type
  port                   = var.port
  vpc_security_group_ids = var.vpc_security_group_ids

  # Security
  iam_database_authentication_enabled = var.iam_database_authentication_enabled
  iam_roles                           = var.iam_roles
  kms_key_id                          = var.kms_key_id
  master_user_secret_kms_key_id       = var.master_user_secret_kms_key_id

  # Compute
  db_cluster_instance_class = local.db_cluster_instance_class # Multi-AZ (1/4)

  # Storage
  allocated_storage = local.allocated_storage # Multi-AZ (2/4)
  storage_encrypted = var.storage_encrypted
  storage_type      = local.storage_type # Multi-AZ (3/4)
  iops              = local.iops # Multi-AZ (4/4)

  # Groups
  db_cluster_parameter_group_name  = var.cluster_param_group_name != null ? var.cluster_param_group_name : aws_rds_cluster_parameter_group.cluster_parameter_group[0].name
  db_instance_parameter_group_name = var.db_param_group_name != null ? var.db_param_group_name : aws_db_parameter_group.db_parameter_group[0].name
  db_subnet_group_name             = var.db_subnet_group_name

  # Custom
  db_system_id = var.db_system_id

  # Backup & Restore
  backtrack_window              = var.backtrack_window
  backup_retention_period       = var.backup_retention_period
  preferred_backup_window       = var.preferred_backup_window
  preferred_maintenance_window  = var.preferred_maintenance_window
  copy_tags_to_snapshot         = var.copy_tags_to_snapshot
  delete_automated_backups      = var.delete_automated_backups
  final_snapshot_identifier     = local.final_snapshot_identifier
  skip_final_snapshot           = var.skip_final_snapshot
  snapshot_identifier           = var.snapshot_identifier
  replication_source_identifier = var.replication_source_identifier

  dynamic "restore_to_point_in_time" {
    for_each = var.restore_to_point_in_time_source_cluster_identifier != null ? [1] : []
    content {
      source_cluster_identifier  = var.restore_to_point_in_time_source_cluster_identifier
      restore_type               = var.restore_to_point_in_time_restore_type
      use_latest_restorable_time = var.restore_to_point_in_time_use_latest_restorable_time
    }
  }

  dynamic "s3_import" {
    for_each = var.s3_import_bucket_name != null ? [1] : []
    content {
      source_engine         = var.s3_import_source_engine
      source_engine_version = var.s3_import_source_engine_version
      bucket_name           = var.s3_import_bucket_name
      bucket_prefix         = var.s3_import_bucket_prefix
      ingestion_role        = var.s3_import_ingestion_role
    }
  }

  # Logging
  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports

  # Tags
  tags = merge(
    var.tags,
    { Name = var.cluster_identifier }
  )

  lifecycle {
    ignore_changes = [availability_zones]
  }
}


################################################################################
#####   Aurora Cluster Instances (aws_rds_cluster_instance)
################################################################################

resource "aws_rds_cluster_instance" "cluster_instances" {
  for_each = local.cluster_instances_map

  # Identifiers
  cluster_identifier = aws_rds_cluster.cluster.id
  identifier         = lookup(each.value, "identifier", "${var.cluster_identifier}-${each.key}")

  # Compute
  instance_class = lookup(each.value, "instance_class", var.db_cluster_instance_class)

  # Engine Versions
  engine                     = aws_rds_cluster.cluster.engine
  engine_version             = aws_rds_cluster.cluster.engine_version
  auto_minor_version_upgrade = lookup(each.value, "auto_minor_version_upgrade", var.allow_major_version_upgrade)
  
  # Networking
  availability_zone = lookup(each.value, "availability_zone", null)

  # Configs
  apply_immediately = lookup(each.value, "apply_immediately", var.apply_immediately)
  promotion_tier    = lookup(each.value, "promotion_tier", null)

  # Groups
  db_parameter_group_name = var.db_param_group_name != null ? var.db_param_group_name : aws_db_parameter_group.db_parameter_group[0].name
  db_subnet_group_name    = aws_rds_cluster.cluster.db_subnet_group_name

  # Monitoring
  monitoring_interval                   = lookup(each.value, "monitoring_interval", null)
  monitoring_role_arn                   = lookup(each.value, "monitoring_role_arn", null)
  performance_insights_enabled          = lookup(each.value, "performance_insights_enabled", true)
  performance_insights_kms_key_id       = lookup(each.value, "performance_insights_kms_key_id", null)
  performance_insights_retention_period = lookup(each.value, "performance_insights_retention_period", 7)

  # Security
  publicly_accessible         = false
  ca_cert_identifier          = lookup(each.value, "ca_cert_identifier", null)
  custom_iam_instance_profile = lookup(each.value, "custom_iam_instance_profile", null)

  # Backup & Restore
  copy_tags_to_snapshot        = lookup(each.value, "copy_tags_to_snapshot", var.copy_tags_to_snapshot)
  preferred_backup_window      = lookup(each.value, "preferred_backup_window", null)
  preferred_maintenance_window = lookup(each.value, "preferred_maintenance_window", null)

  # Tags
  tags = merge(
    { Name = "${var.cluster_identifier}-${each.key}" },
    lookup(each.value, "tags", {})
  )

  # Lifecycle configuration to prevent accidental destruction
  lifecycle {
    prevent_destroy = true
  }
}

################################################################################
#####   Aurora Cluster Param Group (aws_rds_cluster_parameter_group)
################################################################################

resource "aws_rds_cluster_parameter_group" "cluster_parameter_group" {
  count       = var.cluster_param_group_name == null ? 1 : 0
  name        = local.cluster_param_group_name
  family      = var.cluster_param_group_family
  description = var.cluster_param_group_description

  dynamic "parameter" {
    for_each = var.cluster_param_group_parameters
    content {
      name         = parameter.value["name"]
      value        = parameter.value["value"]
      apply_method = parameter.value["apply_method"]
    }
  }

  tags = merge(
    { Name = local.cluster_param_group_name },
    var.cluster_param_group_tags
  )
}

################################################################################
#####   Aurora DB Instance Param Group (aws_db_parameter_group)
################################################################################

resource "aws_db_parameter_group" "db_parameter_group" {
  count       = var.db_param_group_name == null ? 1 : 0
  name        = local.db_param_group_name
  family      = var.db_param_group_family
  description = var.db_param_group_description

  dynamic "parameter" {
    for_each = var.db_param_group_parameters
    content {
      name         = parameter.value["name"]
      value        = parameter.value["value"]
      apply_method = parameter.value["apply_method"]
    }
  }

  tags = merge(
    { Name = local.db_param_group_name },
    var.db_param_group_tags
  )

  lifecycle {
    create_before_destroy = false
  }
}

################################################################################
#####   Aurora Cluster Proxy (aws_db_proxy)
################################################################################

resource "aws_db_proxy" "proxy" {
  count                  = var.enable_db_proxy ? 1 : 0
  name                   = "${var.cluster_identifier}-proxy"
  debug_logging          = var.proxy_debug_logging
  engine_family          = var.proxy_engine_family
  idle_client_timeout    = var.proxy_idle_client_timeout
  require_tls            = var.proxy_require_tls
  role_arn               = var.proxy_role_arn
  vpc_security_group_ids = var.proxy_vpc_security_group_ids
  vpc_subnet_ids         = data.aws_db_subnet_group.subnet_group.subnet_ids

  auth {
    auth_scheme               = var.proxy_auth_scheme
    description               = var.proxy_auth_description
    client_password_auth_type = var.proxy_auth_client_password_auth_type
    iam_auth                  = var.proxy_auth_iam_auth
    secret_arn                = var.proxy_auth_secret_arn
    username                  = var.proxy_auth_username
  }

  tags = merge(
    { Name = "${var.cluster_identifier}-proxy" },
    var.proxy_tags
  )
}

################################################################################
#####   Aurora Cluster Proxy TG (aws_db_proxy_default_target_group)
################################################################################

resource "aws_db_proxy_default_target_group" "target_group" {
  count         = var.enable_db_proxy ? 1 : 0
  db_proxy_name = aws_db_proxy.proxy[0].name

  connection_pool_config {
    connection_borrow_timeout    = var.proxy_connection_borrow_timeout
    init_query                   = var.proxy_init_query
    max_connections_percent      = var.proxy_max_connections_percent
    max_idle_connections_percent = var.proxy_max_idle_connections_percent
    session_pinning_filters      = var.proxy_session_pinning_filters
  }
}

################################################################################
#####   Aurora Cluster Proxy Target (aws_db_proxy_target)
################################################################################

resource "aws_db_proxy_target" "target" {
  count                  = var.enable_db_proxy ? 1 : 0
  db_proxy_name          = aws_db_proxy.proxy[0].name
  db_cluster_identifier  = aws_rds_cluster.cluster.id
  db_instance_identifier = null
  target_group_name      = aws_db_proxy_default_target_group.target_group[0].name
}

################################################################################
#####   Aurora Cluster Proxy Endpoint (aws_db_proxy_endpoint)
################################################################################

resource "aws_db_proxy_endpoint" "writer_endpoint" {
  count                  = var.enable_db_proxy ? 1 : 0
  db_proxy_name          = aws_db_proxy.proxy[0].name
  db_proxy_endpoint_name = "${var.cluster_identifier}-writer"
  vpc_security_group_ids = var.proxy_vpc_security_group_ids
  vpc_subnet_ids         = data.aws_db_subnet_group.subnet_group.subnet_ids
  target_role            = "READ_WRITE"

  tags = merge(
    { Name = "${var.cluster_identifier}-writer-endpoint" },
    var.proxy_writer_endpoint_tags
  )
}

resource "aws_db_proxy_endpoint" "reader_endpoint" {
  count                  = var.enable_db_proxy ? 1 : 0
  db_proxy_name          = aws_db_proxy.proxy[0].name
  db_proxy_endpoint_name = "${var.cluster_identifier}-reader"
  vpc_security_group_ids = var.proxy_vpc_security_group_ids
  vpc_subnet_ids         = data.aws_db_subnet_group.subnet_group.subnet_ids
  target_role            = "READ_ONLY"

  tags = merge(
    { Name = "${var.cluster_identifier}-reader-endpoint" },
    var.proxy_reader_endpoint_tags
  )
}


################################################################################
#####   Aurora DB SNS Event Subscription (aws_db_event_subscription)
################################################################################

resource "aws_db_event_subscription" "db_event_subscription" {
  count        = var.event_subscription_sns_topic_arn != null ? 1 : 0
  name         = var.event_subscription_name
  sns_topic    = var.event_subscription_sns_topic_arn

  source_type  = var.event_subscription_source_type
  source_ids   = var.event_subscription_source_ids

  event_categories = var.event_subscription_categories
  enabled          = var.event_subscription_enabled

  tags = merge(
    { Name = var.event_subscription_name },
    var.event_subscription_tags
  )
}

################################################################################
#####   Aurora Cluster Activity Stream (aws_rds_cluster_activity_stream)
################################################################################

resource "aws_rds_cluster_activity_stream" "db_activity_stream" {
  count        = var.enable_db_activity_stream ? 1 : 0
  resource_arn = aws_rds_cluster.cluster.arn
  mode         = var.activity_stream_mode
  kms_key_id   = aws_kms_key.db_activity_stream[0].key_id
  
  engine_native_audit_fields_included = var.engine_native_audit_fields_included
}

resource "aws_kms_key" "db_activity_stream" {
  count       = var.enable_db_activity_stream ? 1 : 0
  description = "AWS KMS Key to encrypt Database Activity Stream"
}

resource "aws_kms_alias" "db_activity_stream" {
  count         = var.enable_db_activity_stream ? 1 : 0
  name          = "alias/${var.cluster_identifier}-db-stream"
  target_key_id = aws_kms_key.db_activity_stream[0].key_id
}

################################################################################
#####   Aurora Cluster Integraiton (aws_rds_integration)
################################################################################

resource "aws_rds_integration" "integration" {
  count            = var.enable_db_integration ? 1 : 0
  integration_name = "${var.cluster_identifier}-integration"
  source_arn       = aws_rds_cluster.cluster.arn
  target_arn       = var.integration_target_arn
  kms_key_id       = null

  additional_encryption_context = var.integration_additional_encryption_context

  tags = merge(
    { Name = "${var.cluster_identifier}-integration" },
    var.integration_tags
  )
}

################################################################################
#####   DB Instance DMS Endpoint (dms_endpoint)
################################################################################

resource "aws_dms_endpoint" "dms_source_endpoint" {
  count           = var.enable_dms_endpoints ? 1 : 0
  endpoint_id     = "${var.cluster_identifier}-dms-source-endpoint"
  endpoint_type   = "source"
  engine_name     = var.dms_engine_name
  server_name     = aws_rds_cluster.cluster.endpoint
  port            = var.port
  database_name   = var.dms_database_name
  username        = var.master_username
  password        = var.master_password
  ssl_mode        = var.dms_ssl_mode
  certificate_arn = var.dms_certificate_arn
  kms_key_arn     = var.dms_kms_key_id

  extra_connection_attributes = var.dms_extra_connection_attributes
  
  tags = merge(
    { Name = "${var.cluster_identifier}-dms-source-endpoint" },
    var.dms_endpoint_tags
  )
}

resource "aws_dms_endpoint" "dms_target_endpoint" {
  count           = var.enable_dms_endpoints ? 1 : 0
  endpoint_id     = "${var.cluster_identifier}-dms-target-endpoint"
  endpoint_type   = "target"
  engine_name     = var.dms_engine_name
  server_name     = aws_rds_cluster.cluster.endpoint
  port            = var.port
  database_name   = var.dms_database_name
  username        = var.master_username
  password        = var.master_password
  ssl_mode        = var.dms_ssl_mode
  certificate_arn = var.dms_certificate_arn
  kms_key_arn     = var.dms_kms_key_id

  extra_connection_attributes = var.dms_extra_connection_attributes
  
  tags = merge(
    { Name = "${var.cluster_identifier}-dms-target-endpoint" },
    var.dms_endpoint_tags
  )
}


################################################################################
#####   Route53 Writer/Reader DNS (aws_route53_record)
################################################################################

resource "aws_route53_record" "writer_endpoint" {
  count   = var.hosted_zone_id != null ? 1 : 0
  zone_id = var.hosted_zone_id
  name    = local.writer_endpoint
  type    = "CNAME"
  ttl     = 300
  records = [aws_rds_cluster.cluster.endpoint]
}

resource "aws_route53_record" "reader_endpoint" {
  count   = var.hosted_zone_id != null ? 1 : 0
  zone_id = var.hosted_zone_id
  name    = local.reader_endpoint
  type    = "CNAME"
  ttl     = 300
  records = [aws_rds_cluster.cluster.reader_endpoint]
}
