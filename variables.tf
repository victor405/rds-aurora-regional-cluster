################################################################################
#####   Aurora Regional Cluster (aws_rds_cluster)
################################################################################

# Identifiers
variable "cluster_identifier" {
  description = "The identifier for the cluster"
  default     = null
}

variable "database_name" {
  description = "The name for your initial database/schema"
  default     = null
}

# Credentials
variable "master_username" {
  description = "The master username for the database"
  default     = null
}

variable "master_password" {
  description = "The master password for the database"
  default     = null
  sensitive   = true
  
  validation {
    condition     = length(var.master_password) >= 8
    error_message = "The master password must be at least 8 characters."
  }
}

variable "manage_master_user_password" {
  description = "Whether to manage the master user password"
  default     = false
}

# Configs
variable "apply_immediately" {
  description = "Whether any cluster modifications are applied immediately, or during the next maintenance window"
  default     = true
}

variable "deletion_protection" {
  description = "If the DB cluster should have deletion protection enabled"
  default     = true
}

# AWS Managed Active Directory Domain (Generally not used)
variable "domain" {
  description = "The Active Directory Domain to use for the DB cluster"
  default     = null
}

variable "domain_iam_role_name" {
  description = "The name of the IAM role to use when making API calls to the Directory Service"
  default     = null
}

# Engine Versions
variable "engine" {
  description = "The name of the database engine to be used for this DB cluster"
  default     = "aurora-mysql"
}

variable "engine_version" {
  description = "The database engine version"
  default     = "8.0.mysql_aurora.3.07.0"
}

variable "engine_mode" {
  description = "The database engine mode. Serverless V2 is also provisioned"
  default     = "provisioned"
}

variable "allow_major_version_upgrade" {
  description = "Indicates that major version upgrades are allowed"
  default     = true
}

# Serverless
variable "enable_http_endpoint" {
  description = "Whether to enable the Data API endpoint"
  default     = false
}

variable "serverless_v2_scaling_min_capacity" {
  description = "The minimum capacity for the Aurora Serverless v2 cluster"
  default     = 2
}

variable "serverless_v2_scaling_max_capacity" {
  description = "The maximum capacity for the Aurora Serverless v2 cluster"
  default     = 64
}

variable "serverless_scaling_auto_pause" {
  description = "Whether to enable the Aurora Serverless auto-pause feature"
  default     = true
}

variable "serverless_scaling_min_capacity" {
  description = "The minimum capacity for the Aurora Serverless cluster"
  default     = 2
}

variable "serverless_scaling_max_capacity" {
  description = "The maximum capacity for the Aurora Serverless cluster"
  default     = 64
}

variable "serverless_scaling_seconds_until_auto_pause" {
  description = "The time, in seconds, before an Aurora Serverless DB cluster is paused"
  default     = 300
}

variable "serverless_scaling_timeout_action" {
  description = "The action to take when the timeout is reached"
  default     = "ForceApplyCapacityChange"
}

# Cluster
variable "enable_global_write_forwarding" {
  description = "Whether to enable global write forwarding"
  default     = null
}

variable "global_cluster_identifier" {
  description = "The global cluster identifier"
  default     = null
}

variable "source_region" {
  description = "The source region for an encrypted replica DB cluster"
  default     = null
}

# Networking
variable "availability_zones" {
  description = "A list of Availability Zones in which to create the DB cluster"
  default     = []
}

variable "network_type" {
  description = "The network type to use for the DB cluster"
  default     = "IPV4"
}

variable "port" {
  description = "The port on which the DB accepts connections"
  default     = 3306
}

variable "vpc_security_group_ids" {
  description = "A list of VPC security groups to associate with the DB cluster"
  default     = []
}

# Security
variable "iam_database_authentication_enabled" {
  description = "Whether to enable IAM database authentication for the DB cluster"
  default     = false
}

variable "iam_roles" {
  description = "A list of IAM roles to associate with the DB cluster"
  default     = []
}

variable "kms_key_id" {
  description = "The ARN of the KMS key to use when encrypting data at rest"
  default     = null
}

variable "master_user_secret_kms_key_id" {
  description = "The ARN of the KMS key to use when encrypting the master user password"
  default     = null
}

# Compute
variable "db_cluster_instance_class" {
  description = "The instance class to use for the DB cluster (Required for Multi-AZ DB cluster)"
  default     = null
}

# Storage
variable "allocated_storage" {
  description = "The amount of storage to allocate to the DB cluster (Required for Multi-AZ DB cluster)"
  default     = null
}

variable "storage_encrypted" {
  description = "Whether the DB cluster is encrypted"
  default     = true
}

variable "storage_type" {
  description = "The type of storage to use for the DB cluster (Required for Multi-AZ DB cluster)"
  default     = ""
}

variable "iops" {
  description = "The amount of provisioned IOPS for the DB cluster (Required for Multi-AZ DB cluster)"
  default     = null
}

# Groups
variable "cluster_param_group_name" {
  description = "The name of the DB cluster parameter group to associate with this DB cluster"
  default     = null
}

variable "db_param_group_name" {
  description = "The name of the DB instance parameter group to associate with this DB cluster"
  default     = null
}

variable "db_subnet_group_name" {
  description = "The name of the DB subnet group to associate with this DB cluster"
  default     = null
}

# Custom
variable "db_system_id" {
  description = "The DB system ID"
  default     = null
}

# Backup & Restore
variable "backtrack_window" {
  description = "The target backtrack window, in seconds"
  default     = 0
}

variable "backup_retention_period" {
  description = "The number of days for which automated backups are retained"
  default     = 35
}

variable "preferred_backup_window" {
  description = "The daily time range during which automated backups are created"
  default     = "03:00-04:00"
}

variable "preferred_maintenance_window" {
  description = "The weekly time range during which system maintenance can occur"
  default     = "sun:05:00-sun:06:00"
}

variable "copy_tags_to_snapshot" {
  description = "Whether to copy all tags to snapshots"
  default     = true
}

variable "delete_automated_backups" {
  description = "Specifies whether to remove automated backups immediately after the DB cluster is deleted"
  default     = true
}

variable "final_snapshot_identifier" {
  description = "The name of your final DB snapshot when the DB cluster is deleted"
  default     = null
}

variable "skip_final_snapshot" {
  description = "Determines whether a final DB snapshot is created before the DB cluster is deleted"
  default     = false
}

variable "snapshot_identifier" {
  description = "The identifier for the DB snapshot to restore from"
  default     = null
}

variable "replication_source_identifier" {
  description = "The identifier of the DB cluster that will act as the source for the Read Replica"
  default     = null
}

variable "restore_to_point_in_time_source_cluster_identifier" {
  description = "The identifier of the DB cluster that will act as the source for the Read Replica"
  default     = null
}

variable "restore_to_point_in_time_restore_type" {
  description = "The type of restore to be performed"
  default     = null
}

variable "restore_to_point_in_time_use_latest_restorable_time" {
  description = "Whether to use the latest restorable time for the DB cluster"
  default     = null
}

variable "s3_import_source_engine" {
  description = "The source engine for the S3 import"
  default     = null
}

variable "s3_import_source_engine_version" {
  description = "The source engine version for the S3 import"
  default     = null
}

variable "s3_import_bucket_name" {
  description = "The name of the S3 bucket to use for the S3 import"
  default     = null
}

variable "s3_import_bucket_prefix" {
  description = "The prefix for the S3 bucket"
  default     = null
}

variable "s3_import_ingestion_role" {
  description = "The role to use for the S3 import"
  default     = null
}

# Logging
variable "enabled_cloudwatch_logs_exports" {
  description = "The list of log types to enable for export to CloudWatch Logs [audit, error, general, slowquery]"
  default     = null
}

# Tags
variable "tags" {
  description = "A map of tags to add to all resources"
  default     = {}
}

# Custom Variables
variable "database_type" {
  description = "The type of database to create"
  default     = "provisioned"

  validation {
    condition = contains(["provisioned", "serverless", "serverless-v2"], var.database_type)
    error_message = "Value must be either 'provisioned' or 'serverless' or 'serverless-v2'."
  }
}


################################################################################
#####   Aurora Regional Cluster Instances (aws_rds_cluster_instance)
################################################################################

# Custom Variables
variable "cluster_instances" {
  description = "A list of objects defining the DB instances in the cluster"
}

################################################################################
#####   Aurora Regional Cluster Param Group (aws_rds_cluster_param_group)
################################################################################

variable "cluster_param_group_family" {
  description = "The family of the DB cluster parameter group."
  default     = "aurora-mysql8.0"
}

variable "cluster_param_group_description" {
  description = "The description of the DB cluster parameter group."
  default     = "Managed by Terraform"
}

variable "cluster_param_group_parameters" {
  description = "A list of DB parameters to apply."
  default     = []
}

variable "cluster_param_group_tags" {
  description = "A map of tags to assign to the resource."
  default     = {}
}

################################################################################
#####   Aurora Regional DB Instance Param Group (aws_db_parameter_group)
################################################################################

variable "db_param_group_family" {
  description = "The family of the DB parameter group."
  default     = "aurora-mysql8.0"
}

variable "db_param_group_description" {
  description = "The description of the DB parameter group."
  default     = "Managed by Terraform"
}

variable "db_param_group_parameters" {
  description = "A list of DB parameters to apply."
  default     = []
}

variable "db_param_group_tags" {
  description = "A map of tags to assign to the resource."
  default     = {}
}

################################################################################
#####   Aurora Regional Cluster Proxy (aws_db_proxy)
################################################################################

variable "enable_db_proxy" {
  description = "Whether to enable the RDS Proxy"
  default     = false
}

variable "proxy_debug_logging" {
  description = "Whether to enable debug logging for the RDS Proxy"
  default     = false
}

variable "proxy_engine_family" {
  description = "The engine family for the RDS Proxy"
  default     = "MYSQL"
}

variable "proxy_idle_client_timeout" {
  description = "The number of seconds that a connection to the proxy can be inactive before the proxy disconnects it"
  default     = 1800
}

variable "proxy_require_tls" {
  description = "Whether to require Transport Layer Security (TLS) for connections to the proxy"
  default     = true
}

variable "proxy_role_arn" {
  description = "The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in AWS Secrets Manager"
  default     = null
}

variable "proxy_vpc_security_group_ids" {
  description = "A list of VPC security groups to associate with the RDS Proxy"
  default     = []
}

# Using Datasource
# variable "proxy_vpc_subnet_ids" {
#   description = "A list of VPC subnet IDs to associate with the RDS Proxy"
#   default     = []
# }

variable "proxy_auth_scheme" {
  description = "The type of authentication that the RDS Proxy uses for connections from the proxy to the DB"
  default     = "SECRETS"
}

variable "proxy_auth_description" {
  description = "The description of the RDS Proxy authentication"
  default     = null
}

variable "proxy_auth_client_password_auth_type" {
  description = "The type of authentication that the RDS Proxy uses for connections from the proxy to the DB"
  default     = "MYSQL_NATIVE_PASSWORD"
}

variable "proxy_auth_iam_auth" {
  description = "Whether to require the IAM authentication for the RDS Proxy"
  default     = "DISABLED"
}

variable "proxy_auth_secret_arn" {
  description = "The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in AWS Secrets Manager"
  default     = null
}

variable "proxy_auth_username" {
  description = "The username to use for the RDS Proxy"
  default     = null
}

variable "proxy_tags" {
  description = "A map of tags to assign to the RDS Proxy"
  default     = {}
}


################################################################################
#####   Aurora Cluster Proxy TG (aws_db_proxy_default_target_group)
################################################################################

variable "proxy_connection_borrow_timeout" {
  description = "The number of seconds for a proxy to wait for a connection to become available in the connection pool"
  default     = 120
}

variable "proxy_init_query" {
  description = "The initial SQL statement to run when a new connection is opened"
  default     = "SET x=1, y=2"
}

variable "proxy_max_connections_percent" {
  description = "The maximum size of the connection pool for each target in a target group"
  default     = 100
}

variable "proxy_max_idle_connections_percent" {
  description = "The maximum size of the connection pool for each target in a target group"
  default     = 50
}

variable "proxy_session_pinning_filters" {
  description = "The criteria that determines whether a new connection should be pinned to the same target"
  default     = ["EXCLUDE_VARIABLE_SETS"]
}

################################################################################
#####   Aurora Cluster Proxy Target (aws_db_proxy_target)
################################################################################

# None

################################################################################
#####   Aurora Cluster Proxy Endpoint (aws_db_proxy_endpoint)
################################################################################

variable "proxy_writer_endpoint_tags" {
  description = "A map of tags to assign to the RDS Proxy Writer Endpoint"
  default     = {}
}

variable "proxy_reader_endpoint_tags" {
  description = "A map of tags to assign to the RDS Proxy Reader Endpoint"
  default     = {}
}

################################################################################
#####   Aurora Cluster Integraiton (aws_rds_integration)
################################################################################

variable "enable_db_integration" {
  description = "Flag to create the DB integration."
  default     = false
}

variable "integration_target_arn" {
  description = "The ARN of the target service."
  default     = null
}

variable "integration_additional_encryption_context" {
  description = "Additional encryption context to use when encrypting the data key."
  default     = {}
}

variable "integration_tags" {
  description = "A map of tags to assign to the resource."
  default     = {}
}

################################################################################
#####   Aurora DB SNS Event Subscription (aws_db_event_subscription)
################################################################################

variable "event_subscription_name" {
  description = "The name of the DB event subscription."
  default     = "rds-event-sub"
}

variable "event_subscription_sns_topic_arn" {
  description = "The ARN of the SNS topic to send events to."
  default     = null
}

variable "event_subscription_source_type" {
  description = "The type of source that will be generating the events."
  default     = "db-instance"
}

variable "event_subscription_source_ids" {
  description = "A list of identifiers of the event sources for which events will be returned."
  default     = []
}

variable "event_subscription_categories" {
  description = "A list of event categories for a SourceType that you want to subscribe to."
  default     = [
    "availability",
    "deletion",
    "failover",
    "failure",
    "low storage",
    "maintenance",
    "notification",
    "read replica",
    "recovery",
    "restoration"
  ]
}

variable "event_subscription_enabled" {
  description = "A boolean flag to enable/disable the subscription."
  default     = true
}

variable "event_subscription_tags" {
  description = "A map of tags to assign to the resource."
  default     = {}
}


################################################################################
#####   Aurora Cluster Activity Stream (aws_rds_cluster_activity_stream)
################################################################################

variable "enable_db_activity_stream" {
  description = "Flag to create the DB activity stream."
  default     = false
}

variable "activity_stream_mode" {
  description = "Specifies the mode of the database activity stream. One of: sync, async."
  default     = "async"
}

variable "engine_native_audit_fields_included" {
  description = "Specifies whether the database activity stream includes engine-native audit fields."
  default     = null
}


################################################################################
#####   DB Instance DMS Endpoint (aws_dms_endpoint)
################################################################################

variable "enable_dms_endpoints" {
  description = "Flag to create the DMS endpoint."
  default     = true
}

variable "dms_engine_name" {
  description = "The name of the database engine."
  default     = "aurora"
}

variable "dms_database_name" {
  description = "The name of the database."
  default     = null
}

variable "dms_ssl_mode" {
  description = "The SSL mode to use for the connection."
  default     = "none"
}

variable "dms_certificate_arn" {
  description = "The ARN for the certificate."
  default     = null
}

variable "dms_kms_key_id" {
  description = "The ARN for the KMS key."
  default     = null
}

variable "dms_extra_connection_attributes" {
  description = "Additional connection attributes to use when connecting to the endpoint."
  default     = null
}

variable "dms_endpoint_tags" {
  description = "A map of tags to assign to the resource."
  default     = {}
}


################################################################################
#####   Route53 Writer/Reader DNS (aws_route53_record)
################################################################################

variable "hosted_zone_id" {
  description = "Hosted Route53 DNS Zone"
  default     = null
}

variable "domain_name" {
  description = "Domain name of Hosted Zone"
  default     = null
}

variable "writer_subdomain" {
  description = "Route53 Writer Cluster DNS Subdomain"
  default     = null
}

variable "reader_subdomain" {
  description = "Route53 Reader Cluster DNS Subdomain"
  default     = null
}