################################################################################
#####   Aurora Regional Cluster (aws_rds_cluster)
################################################################################

output "cluster_arn" {
  description = "Amazon Resource Name (ARN) of the RDS cluster"
  value       = aws_rds_cluster.cluster.arn
}

output "cluster_id" {
  description = "RDS cluster ID"
  value       = aws_rds_cluster.cluster.id
}

output "cluster_identifier" {
  description = "RDS cluster identifier"
  value       = aws_rds_cluster.cluster.cluster_identifier
}

output "cluster_resource_id" {
  description = "RDS cluster resource ID"
  value       = aws_rds_cluster.cluster.cluster_resource_id
}

output "cluster_members" {
  description = "List of RDS cluster members"
  value       = aws_rds_cluster.cluster.cluster_members
}

output "cluster_availability_zones" {
  description = "Availability zones of the RDS cluster"
  value       = aws_rds_cluster.cluster.availability_zones
}

output "cluster_backup_retention_period" {
  description = "Backup retention period for the RDS cluster"
  value       = aws_rds_cluster.cluster.backup_retention_period
}

output "cluster_preferred_backup_window" {
  description = "Preferred backup window for the RDS cluster"
  value       = aws_rds_cluster.cluster.preferred_backup_window
}

output "cluster_preferred_maintenance_window" {
  description = "Preferred maintenance window for the RDS cluster"
  value       = aws_rds_cluster.cluster.preferred_maintenance_window
}

output "cluster_endpoint" {
  description = "Endpoint address for the RDS cluster"
  value       = aws_rds_cluster.cluster.endpoint
}

output "cluster_reader_endpoint" {
  description = "Reader endpoint address for the RDS cluster"
  value       = aws_rds_cluster.cluster.reader_endpoint
}

output "cluster_engine" {
  description = "Database engine for the RDS cluster"
  value       = aws_rds_cluster.cluster.engine
}

output "cluster_engine_version_actual" {
  description = "Actual database engine version for the RDS cluster"
  value       = aws_rds_cluster.cluster.engine_version_actual
}

output "cluster_database_name" {
  description = "Database name for the RDS cluster"
  value       = aws_rds_cluster.cluster.database_name
}

output "cluster_port" {
  description = "Port number on which the RDS cluster accepts connections"
  value       = aws_rds_cluster.cluster.port
}

output "cluster_master_username" {
  description = "Master username for the RDS cluster"
  value       = aws_rds_cluster.cluster.master_username
}

output "cluster_master_user_secret_kms_key_id" {
  description = "KMS key ID for the master user secret of the RDS cluster"
  value       = length(aws_rds_cluster.cluster.master_user_secret) > 0 ? aws_rds_cluster.cluster.master_user_secret[0].kms_key_id : null
}

output "cluster_master_user_secret_secret_arn" {
  description = "Secret ARN for the master user secret of the RDS cluster"
  value       = length(aws_rds_cluster.cluster.master_user_secret) > 0 ? aws_rds_cluster.cluster.master_user_secret[0].secret_arn : null
}

output "cluster_master_user_secret_secret_status" {
  description = "Secret status for the master user secret of the RDS cluster"
  value       = length(aws_rds_cluster.cluster.master_user_secret) > 0 ? aws_rds_cluster.cluster.master_user_secret[0].secret_status : null
}

output "cluster_storage_encrypted" {
  description = "Specifies whether the RDS cluster storage is encrypted"
  value       = aws_rds_cluster.cluster.storage_encrypted
}

output "cluster_replication_source_identifier" {
  description = "Replication source identifier for the RDS cluster"
  value       = aws_rds_cluster.cluster.replication_source_identifier
}

output "cluster_hosted_zone_id" {
  description = "Hosted zone ID for the RDS cluster"
  value       = aws_rds_cluster.cluster.hosted_zone_id
}

output "cluster_tags_all" {
  description = "Map of tags assigned to the RDS cluster, including those inherited from the provider default_tags configuration block"
  value       = aws_rds_cluster.cluster.tags_all
}


################################################################################
#####   Aurora Regional Cluster Instances (aws_rds_cluster_instance)
################################################################################

output "rds_cluster_instance_arns" {
  description = "Amazon Resource Name (ARN) of cluster instances"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.arn }
}

output "rds_cluster_instance_cluster_identifiers" {
  description = "RDS Cluster Identifiers"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.cluster_identifier }
}

output "rds_cluster_instance_identifiers" {
  description = "Instance identifiers"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.identifier }
}

output "rds_cluster_instance_ids" {
  description = "Instance IDs"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.id }
}

output "rds_cluster_instance_writers" {
  description = "Boolean indicating if this instance is writable. False indicates this instance is a read replica."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.writer }
}

output "rds_cluster_instance_availability_zones" {
  description = "Availability zones of the instances"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.availability_zone }
}

output "rds_cluster_instance_endpoints" {
  description = "DNS addresses for the instances. May not be writable"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.endpoint }
}

output "rds_cluster_instance_engines" {
  description = "Database engines"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.engine }
}

output "rds_cluster_instance_engine_versions_actual" {
  description = "Actual database engine versions"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.engine_version_actual }
}

output "rds_cluster_instance_ports" {
  description = "Database ports"
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.port }
}

output "rds_cluster_instance_storage_encrypted" {
  description = "Specifies whether the DB cluster is encrypted."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.storage_encrypted }
}

output "rds_cluster_instance_kms_key_ids" {
  description = "ARNs for the KMS encryption keys if one is set to the cluster."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.kms_key_id }
}

output "rds_cluster_instance_network_types" {
  description = "Network types of the DB instances."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.network_type }
}

output "rds_cluster_instance_dbi_resource_ids" {
  description = "Region-unique, immutable identifiers for the DB instances."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.dbi_resource_id }
}

output "rds_cluster_instance_performance_insights_enabled" {
  description = "Specifies whether Performance Insights is enabled or not."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.performance_insights_enabled }
}

output "rds_cluster_instance_performance_insights_kms_key_ids" {
  description = "ARNs for the KMS encryption keys used by Performance Insights."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.performance_insights_kms_key_id }
}

output "rds_cluster_instance_tags_all" {
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = { for k, v in aws_rds_cluster_instance.cluster_instances : k => v.tags_all }
}


################################################################################
#####   Aurora Regional Cluster Param Group (aws_rds_cluster_param_group)
################################################################################

output "cluster_param_group_id" {
  description = "The DB cluster parameter group name."
  value       = length(aws_rds_cluster_parameter_group.cluster_parameter_group) > 0 ? aws_rds_cluster_parameter_group.cluster_parameter_group[0].id : null
}

output "cluster_param_group_arn" {
  description = "The ARN of the DB cluster parameter group."
  value       = length(aws_rds_cluster_parameter_group.cluster_parameter_group) > 0 ? aws_rds_cluster_parameter_group.cluster_parameter_group[0].arn : null
}

output "cluster_param_group_tags_all" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = length(aws_rds_cluster_parameter_group.cluster_parameter_group) > 0 ? aws_rds_cluster_parameter_group.cluster_parameter_group[0].tags_all : {}
}

################################################################################
#####   Aurora Regional DB Instance Param Group (aws_db_parameter_group)
################################################################################

output "db_param_group_id" {
  description = "The DB parameter group name."
  value       = length(aws_db_parameter_group.db_parameter_group) > 0 ? aws_db_parameter_group.db_parameter_group[0].id : null
}

output "db_param_group_arn" {
  description = "The ARN of the DB parameter group."
  value       = length(aws_db_parameter_group.db_parameter_group) > 0 ? aws_db_parameter_group.db_parameter_group[0].arn : null
}

output "db_param_group_tags_all" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = length(aws_db_parameter_group.db_parameter_group) > 0 ? aws_db_parameter_group.db_parameter_group[0].tags_all : {}
}


################################################################################
#####   Aurora Regional Cluster Proxy (aws_db_proxy)
################################################################################

output "db_proxy_id" {
  description = "The ID of the RDS proxy."
  value       = length(aws_db_proxy.proxy) > 0 ? aws_db_proxy.proxy[0].id : null
}

output "db_proxy_arn" {
  description = "The ARN of the RDS proxy."
  value       = length(aws_db_proxy.proxy) > 0 ? aws_db_proxy.proxy[0].arn : null
}

output "db_proxy_endpoint" {
  description = "The endpoint of the RDS proxy."
  value       = length(aws_db_proxy.proxy) > 0 ? aws_db_proxy.proxy[0].endpoint : null
}

output "db_proxy_tags_all" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = length(aws_db_proxy.proxy) > 0 ? aws_db_proxy.proxy[0].tags_all : {}
}

################################################################################
#####   Aurora Cluster Proxy TG (aws_db_proxy_default_target_group)
################################################################################

output "db_proxy_default_target_group_id" {
  description = "The ID of the default target group for the RDS DB Proxy."
  value       = length(aws_db_proxy_default_target_group.target_group) > 0 ? aws_db_proxy_default_target_group.target_group[0].id : ""
}

output "db_proxy_default_target_group_arn" {
  description = "The ARN of the default target group for the RDS DB Proxy."
  value       = length(aws_db_proxy_default_target_group.target_group) > 0 ? aws_db_proxy_default_target_group.target_group[0].arn : ""
}

output "db_proxy_default_target_group_name" {
  description = "The name of the default target group for the RDS DB Proxy."
  value       = length(aws_db_proxy_default_target_group.target_group) > 0 ? aws_db_proxy_default_target_group.target_group[0].name : ""
}

################################################################################
#####   Aurora Cluster Proxy Target (aws_db_proxy_target)
################################################################################

output "db_proxy_target_endpoint" {
  description = "Hostname for the target RDS DB Instance. Only returned for RDS_INSTANCE type."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].endpoint : ""
}

output "db_proxy_target_id" {
  description = "Identifier of db_proxy_name, target_group_name, target type, and resource identifier separated by forward slashes."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].id : ""
}

output "db_proxy_target_port" {
  description = "Port for the target RDS DB Instance or Aurora DB Cluster."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].port : ""
}

output "db_proxy_target_rds_resource_id" {
  description = "Identifier representing the DB Instance or DB Cluster target."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].rds_resource_id : ""
}

output "db_proxy_target_target_arn" {
  description = "Amazon Resource Name (ARN) for the DB instance or DB cluster. Currently not returned by the RDS API."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].target_arn : ""
}

output "db_proxy_target_tracked_cluster_id" {
  description = "DB Cluster identifier for the DB Instance target."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].tracked_cluster_id : ""
}

output "db_proxy_target_type" {
  description = "Type of target. E.g., RDS_INSTANCE or TRACKED_CLUSTER."
  value       = length(aws_db_proxy_target.target) > 0 ? aws_db_proxy_target.target[0].type : ""
}


################################################################################
#####   Aurora Cluster Proxy Endpoint (aws_db_proxy_endpoint)
################################################################################

output "db_proxy_writer_endpoint_id" {
  description = "The name of the proxy and proxy endpoint separated by / for the writer endpoint."
  value       = length(aws_db_proxy_endpoint.writer_endpoint) > 0 ? aws_db_proxy_endpoint.writer_endpoint[0].id : ""
}

output "db_proxy_writer_endpoint_arn" {
  description = "The Amazon Resource Name (ARN) for the writer proxy endpoint."
  value       = length(aws_db_proxy_endpoint.writer_endpoint) > 0 ? aws_db_proxy_endpoint.writer_endpoint[0].arn : ""
}

output "db_proxy_writer_endpoint" {
  description = "The endpoint to connect to the writer proxy."
  value       = length(aws_db_proxy_endpoint.writer_endpoint) > 0 ? aws_db_proxy_endpoint.writer_endpoint[0].endpoint : ""
}

output "db_proxy_writer_is_default" {
  description = "Indicates whether this endpoint is the default endpoint for the writer DB proxy."
  value       = length(aws_db_proxy_endpoint.writer_endpoint) > 0 ? aws_db_proxy_endpoint.writer_endpoint[0].is_default : false
}

output "db_proxy_writer_vpc_id" {
  description = "The VPC ID of the writer DB proxy endpoint."
  value       = length(aws_db_proxy_endpoint.writer_endpoint) > 0 ? aws_db_proxy_endpoint.writer_endpoint[0].vpc_id : ""
}

output "db_proxy_reader_endpoint_id" {
  description = "The name of the proxy and proxy endpoint separated by / for the reader endpoint."
  value       = length(aws_db_proxy_endpoint.reader_endpoint) > 0 ? aws_db_proxy_endpoint.reader_endpoint[0].id : ""
}

output "db_proxy_reader_endpoint_arn" {
  description = "The Amazon Resource Name (ARN) for the reader proxy endpoint."
  value       = length(aws_db_proxy_endpoint.reader_endpoint) > 0 ? aws_db_proxy_endpoint.reader_endpoint[0].arn : ""
}

output "db_proxy_reader_endpoint" {
  description = "The endpoint to connect to the reader proxy."
  value       = length(aws_db_proxy_endpoint.reader_endpoint) > 0 ? aws_db_proxy_endpoint.reader_endpoint[0].endpoint : ""
}

output "db_proxy_reader_is_default" {
  description = "Indicates whether this endpoint is the default endpoint for the reader DB proxy."
  value       = length(aws_db_proxy_endpoint.reader_endpoint) > 0 ? aws_db_proxy_endpoint.reader_endpoint[0].is_default : false
}

output "db_proxy_reader_vpc_id" {
  description = "The VPC ID of the reader DB proxy endpoint."
  value       = length(aws_db_proxy_endpoint.reader_endpoint) > 0 ? aws_db_proxy_endpoint.reader_endpoint[0].vpc_id : ""
}


################################################################################
#####   Aurora DB SNS Event Subscription (aws_db_event_subscription)
################################################################################

output "db_event_subscription_id" {
  description = "The name of the RDS event notification subscription."
  value       = length(aws_db_event_subscription.db_event_subscription) > 0 ? aws_db_event_subscription.db_event_subscription[0].id : null
}

output "db_event_subscription_arn" {
  description = "The ARN of the RDS event notification subscription."
  value       = length(aws_db_event_subscription.db_event_subscription) > 0 ? aws_db_event_subscription.db_event_subscription[0].arn : null
}

output "db_event_subscription_customer_aws_id" {
  description = "The AWS customer account associated with the RDS event notification subscription."
  value       = length(aws_db_event_subscription.db_event_subscription) > 0 ? aws_db_event_subscription.db_event_subscription[0].customer_aws_id : null
}

output "db_event_subscription_tags_all" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = length(aws_db_event_subscription.db_event_subscription) > 0 ? aws_db_event_subscription.db_event_subscription[0].tags_all : {}
}

################################################################################
#####   Aurora Cluster Activity Stream (aws_rds_cluster_activity_stream)
################################################################################

output "db_activity_stream_id" {
  description = "The Amazon Resource Name (ARN) of the DB cluster activity stream."
  value       = length(aws_rds_cluster_activity_stream.db_activity_stream) > 0 ? aws_rds_cluster_activity_stream.db_activity_stream[0].id : null
}

output "db_activity_stream_kinesis_stream_name" {
  description = "The name of the Amazon Kinesis data stream to be used for the database activity stream."
  value       = length(aws_rds_cluster_activity_stream.db_activity_stream) > 0 ? aws_rds_cluster_activity_stream.db_activity_stream[0].kinesis_stream_name : null
}

################################################################################
#####   Aurora Cluster Integraiton (aws_rds_integration)
################################################################################

output "rds_integration_arn" {
  description = "ARN of the RDS Integration."
  value       = length(aws_rds_integration.integration) > 0 ? aws_rds_integration.integration[0].arn : ""
}

output "rds_integration_id" {
  description = "ID of the RDS Integration."
  value       = length(aws_rds_integration.integration) > 0 ? aws_rds_integration.integration[0].id : ""
}

output "rds_integration_tags_all" {
  description = "A map of tags assigned to the RDS Integration, including those inherited from the provider default_tags configuration block."
  value       = length(aws_rds_integration.integration) > 0 ? aws_rds_integration.integration[0].tags_all : {}
}


################################################################################
#####   DB Instance DMS Endpoint (aws_dms_endpoint)
################################################################################

output "dms_source_endpoint_arn" {
  description = "ARN for the source DMS endpoint."
  value       = length(aws_dms_endpoint.dms_source_endpoint) > 0 ? aws_dms_endpoint.dms_source_endpoint[0].endpoint_arn : ""
}

output "dms_source_endpoint_tags_all" {
  description = "Map of tags assigned to the source DMS endpoint, including those inherited from the provider default_tags configuration block."
  value       = length(aws_dms_endpoint.dms_source_endpoint) > 0 ? aws_dms_endpoint.dms_source_endpoint[0].tags_all : {}
}

output "dms_target_endpoint_arn" {
  description = "ARN for the target DMS endpoint."
  value       = length(aws_dms_endpoint.dms_target_endpoint) > 0 ? aws_dms_endpoint.dms_target_endpoint[0].endpoint_arn : ""
}

output "dms_target_endpoint_tags_all" {
  description = "Map of tags assigned to the target DMS endpoint, including those inherited from the provider default_tags configuration block."
  value       = length(aws_dms_endpoint.dms_target_endpoint) > 0 ? aws_dms_endpoint.dms_target_endpoint[0].tags_all : {}
}


################################################################################
#####   Route53 Writer/Reader DNS (aws_route53_record)
################################################################################

output "route53_writer_name" {
  description = "The names of the Route 53 record."
  value       = length(aws_route53_record.writer_endpoint) > 0 ? aws_route53_record.writer_endpoint[0].name : ""
}

output "route53_writer_fqdn" {
  description = "The FQDNs of the Route 53 record."
  value       = length(aws_route53_record.writer_endpoint) > 0 ? aws_route53_record.writer_endpoint[0].fqdn : ""
}

output "route53_reader_name" {
  description = "The names of the Route 53 record."
  value       = length(aws_route53_record.reader_endpoint) > 0 ? aws_route53_record.reader_endpoint[0].name : ""
}

output "route53_reader_fqdn" {
  description = "The FQDNs of the Route 53 record."
  value       = length(aws_route53_record.reader_endpoint) > 0 ? aws_route53_record.reader_endpoint[0].fqdn : ""
}
