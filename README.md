<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_db_event_subscription.db_event_subscription](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_event_subscription) | resource |
| [aws_db_parameter_group.db_parameter_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_parameter_group) | resource |
| [aws_db_proxy.proxy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_proxy) | resource |
| [aws_db_proxy_default_target_group.target_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_proxy_default_target_group) | resource |
| [aws_db_proxy_endpoint.reader_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_proxy_endpoint) | resource |
| [aws_db_proxy_endpoint.writer_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_proxy_endpoint) | resource |
| [aws_db_proxy_target.target](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_proxy_target) | resource |
| [aws_dms_endpoint.dms_source_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_endpoint) | resource |
| [aws_dms_endpoint.dms_target_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_endpoint) | resource |
| [aws_kms_alias.db_activity_stream](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_alias) | resource |
| [aws_kms_key.db_activity_stream](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_key) | resource |
| [aws_rds_cluster.cluster](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster) | resource |
| [aws_rds_cluster_activity_stream.db_activity_stream](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster_activity_stream) | resource |
| [aws_rds_cluster_instance.cluster_instances](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster_instance) | resource |
| [aws_rds_cluster_parameter_group.cluster_parameter_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster_parameter_group) | resource |
| [aws_rds_integration.integration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_integration) | resource |
| [aws_route53_record.reader_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_route53_record.writer_endpoint](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_db_subnet_group.subnet_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/db_subnet_group) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_activity_stream_mode"></a> [activity\_stream\_mode](#input\_activity\_stream\_mode) | Specifies the mode of the database activity stream. One of: sync, async. | `string` | `"async"` | no |
| <a name="input_allocated_storage"></a> [allocated\_storage](#input\_allocated\_storage) | The amount of storage to allocate to the DB cluster (Required for Multi-AZ DB cluster) | `any` | `null` | no |
| <a name="input_allow_major_version_upgrade"></a> [allow\_major\_version\_upgrade](#input\_allow\_major\_version\_upgrade) | Indicates that major version upgrades are allowed | `bool` | `true` | no |
| <a name="input_apply_immediately"></a> [apply\_immediately](#input\_apply\_immediately) | Whether any cluster modifications are applied immediately, or during the next maintenance window | `bool` | `true` | no |
| <a name="input_availability_zones"></a> [availability\_zones](#input\_availability\_zones) | A list of Availability Zones in which to create the DB cluster | `list` | `[]` | no |
| <a name="input_backtrack_window"></a> [backtrack\_window](#input\_backtrack\_window) | The target backtrack window, in seconds | `number` | `0` | no |
| <a name="input_backup_retention_period"></a> [backup\_retention\_period](#input\_backup\_retention\_period) | The number of days for which automated backups are retained | `number` | `35` | no |
| <a name="input_cluster_identifier"></a> [cluster\_identifier](#input\_cluster\_identifier) | The identifier for the cluster | `any` | `null` | no |
| <a name="input_cluster_instances"></a> [cluster\_instances](#input\_cluster\_instances) | A list of objects defining the DB instances in the cluster | `any` | n/a | yes |
| <a name="input_cluster_param_group_description"></a> [cluster\_param\_group\_description](#input\_cluster\_param\_group\_description) | The description of the DB cluster parameter group. | `string` | `"Managed by Terraform"` | no |
| <a name="input_cluster_param_group_family"></a> [cluster\_param\_group\_family](#input\_cluster\_param\_group\_family) | The family of the DB cluster parameter group. | `string` | `"aurora-mysql8.0"` | no |
| <a name="input_cluster_param_group_name"></a> [cluster\_param\_group\_name](#input\_cluster\_param\_group\_name) | The name of the DB cluster parameter group to associate with this DB cluster | `any` | `null` | no |
| <a name="input_cluster_param_group_parameters"></a> [cluster\_param\_group\_parameters](#input\_cluster\_param\_group\_parameters) | A list of DB parameters to apply. | `list` | `[]` | no |
| <a name="input_cluster_param_group_tags"></a> [cluster\_param\_group\_tags](#input\_cluster\_param\_group\_tags) | A map of tags to assign to the resource. | `map` | `{}` | no |
| <a name="input_copy_tags_to_snapshot"></a> [copy\_tags\_to\_snapshot](#input\_copy\_tags\_to\_snapshot) | Whether to copy all tags to snapshots | `bool` | `true` | no |
| <a name="input_database_name"></a> [database\_name](#input\_database\_name) | The name for your initial database/schema | `any` | `null` | no |
| <a name="input_database_type"></a> [database\_type](#input\_database\_type) | The type of database to create | `string` | `"provisioned"` | no |
| <a name="input_db_cluster_instance_class"></a> [db\_cluster\_instance\_class](#input\_db\_cluster\_instance\_class) | The instance class to use for the DB cluster (Required for Multi-AZ DB cluster) | `any` | `null` | no |
| <a name="input_db_param_group_description"></a> [db\_param\_group\_description](#input\_db\_param\_group\_description) | The description of the DB parameter group. | `string` | `"Managed by Terraform"` | no |
| <a name="input_db_param_group_family"></a> [db\_param\_group\_family](#input\_db\_param\_group\_family) | The family of the DB parameter group. | `string` | `"aurora-mysql8.0"` | no |
| <a name="input_db_param_group_name"></a> [db\_param\_group\_name](#input\_db\_param\_group\_name) | The name of the DB instance parameter group to associate with this DB cluster | `any` | `null` | no |
| <a name="input_db_param_group_parameters"></a> [db\_param\_group\_parameters](#input\_db\_param\_group\_parameters) | A list of DB parameters to apply. | `list` | `[]` | no |
| <a name="input_db_param_group_tags"></a> [db\_param\_group\_tags](#input\_db\_param\_group\_tags) | A map of tags to assign to the resource. | `map` | `{}` | no |
| <a name="input_db_subnet_group_name"></a> [db\_subnet\_group\_name](#input\_db\_subnet\_group\_name) | The name of the DB subnet group to associate with this DB cluster | `any` | `null` | no |
| <a name="input_db_system_id"></a> [db\_system\_id](#input\_db\_system\_id) | The DB system ID | `any` | `null` | no |
| <a name="input_delete_automated_backups"></a> [delete\_automated\_backups](#input\_delete\_automated\_backups) | Specifies whether to remove automated backups immediately after the DB cluster is deleted | `bool` | `true` | no |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | If the DB cluster should have deletion protection enabled | `bool` | `true` | no |
| <a name="input_dms_certificate_arn"></a> [dms\_certificate\_arn](#input\_dms\_certificate\_arn) | The ARN for the certificate. | `any` | `null` | no |
| <a name="input_dms_database_name"></a> [dms\_database\_name](#input\_dms\_database\_name) | The name of the database. | `any` | `null` | no |
| <a name="input_dms_endpoint_tags"></a> [dms\_endpoint\_tags](#input\_dms\_endpoint\_tags) | A map of tags to assign to the resource. | `map` | `{}` | no |
| <a name="input_dms_engine_name"></a> [dms\_engine\_name](#input\_dms\_engine\_name) | The name of the database engine. | `string` | `"aurora"` | no |
| <a name="input_dms_extra_connection_attributes"></a> [dms\_extra\_connection\_attributes](#input\_dms\_extra\_connection\_attributes) | Additional connection attributes to use when connecting to the endpoint. | `any` | `null` | no |
| <a name="input_dms_kms_key_id"></a> [dms\_kms\_key\_id](#input\_dms\_kms\_key\_id) | The ARN for the KMS key. | `any` | `null` | no |
| <a name="input_dms_ssl_mode"></a> [dms\_ssl\_mode](#input\_dms\_ssl\_mode) | The SSL mode to use for the connection. | `string` | `"none"` | no |
| <a name="input_domain"></a> [domain](#input\_domain) | The Active Directory Domain to use for the DB cluster | `any` | `null` | no |
| <a name="input_domain_iam_role_name"></a> [domain\_iam\_role\_name](#input\_domain\_iam\_role\_name) | The name of the IAM role to use when making API calls to the Directory Service | `any` | `null` | no |
| <a name="input_domain_name"></a> [domain\_name](#input\_domain\_name) | Domain name of Hosted Zone | `any` | `null` | no |
| <a name="input_enable_db_activity_stream"></a> [enable\_db\_activity\_stream](#input\_enable\_db\_activity\_stream) | Flag to create the DB activity stream. | `bool` | `false` | no |
| <a name="input_enable_db_integration"></a> [enable\_db\_integration](#input\_enable\_db\_integration) | Flag to create the DB integration. | `bool` | `false` | no |
| <a name="input_enable_db_proxy"></a> [enable\_db\_proxy](#input\_enable\_db\_proxy) | Whether to enable the RDS Proxy | `bool` | `false` | no |
| <a name="input_enable_dms_endpoints"></a> [enable\_dms\_endpoints](#input\_enable\_dms\_endpoints) | Flag to create the DMS endpoint. | `bool` | `true` | no |
| <a name="input_enable_global_write_forwarding"></a> [enable\_global\_write\_forwarding](#input\_enable\_global\_write\_forwarding) | Whether to enable global write forwarding | `any` | `null` | no |
| <a name="input_enable_http_endpoint"></a> [enable\_http\_endpoint](#input\_enable\_http\_endpoint) | Whether to enable the Data API endpoint | `bool` | `false` | no |
| <a name="input_enabled_cloudwatch_logs_exports"></a> [enabled\_cloudwatch\_logs\_exports](#input\_enabled\_cloudwatch\_logs\_exports) | The list of log types to enable for export to CloudWatch Logs [audit, error, general, slowquery] | `any` | `null` | no |
| <a name="input_engine"></a> [engine](#input\_engine) | The name of the database engine to be used for this DB cluster | `string` | `"aurora-mysql"` | no |
| <a name="input_engine_mode"></a> [engine\_mode](#input\_engine\_mode) | The database engine mode. Serverless V2 is also provisioned | `string` | `"provisioned"` | no |
| <a name="input_engine_native_audit_fields_included"></a> [engine\_native\_audit\_fields\_included](#input\_engine\_native\_audit\_fields\_included) | Specifies whether the database activity stream includes engine-native audit fields. | `any` | `null` | no |
| <a name="input_engine_version"></a> [engine\_version](#input\_engine\_version) | The database engine version | `string` | `"8.0.mysql_aurora.3.07.0"` | no |
| <a name="input_event_subscription_categories"></a> [event\_subscription\_categories](#input\_event\_subscription\_categories) | A list of event categories for a SourceType that you want to subscribe to. | `list` | <pre>[<br>  "availability",<br>  "deletion",<br>  "failover",<br>  "failure",<br>  "low storage",<br>  "maintenance",<br>  "notification",<br>  "read replica",<br>  "recovery",<br>  "restoration"<br>]</pre> | no |
| <a name="input_event_subscription_enabled"></a> [event\_subscription\_enabled](#input\_event\_subscription\_enabled) | A boolean flag to enable/disable the subscription. | `bool` | `true` | no |
| <a name="input_event_subscription_name"></a> [event\_subscription\_name](#input\_event\_subscription\_name) | The name of the DB event subscription. | `string` | `"rds-event-sub"` | no |
| <a name="input_event_subscription_sns_topic_arn"></a> [event\_subscription\_sns\_topic\_arn](#input\_event\_subscription\_sns\_topic\_arn) | The ARN of the SNS topic to send events to. | `any` | `null` | no |
| <a name="input_event_subscription_source_ids"></a> [event\_subscription\_source\_ids](#input\_event\_subscription\_source\_ids) | A list of identifiers of the event sources for which events will be returned. | `list` | `[]` | no |
| <a name="input_event_subscription_source_type"></a> [event\_subscription\_source\_type](#input\_event\_subscription\_source\_type) | The type of source that will be generating the events. | `string` | `"db-instance"` | no |
| <a name="input_event_subscription_tags"></a> [event\_subscription\_tags](#input\_event\_subscription\_tags) | A map of tags to assign to the resource. | `map` | `{}` | no |
| <a name="input_final_snapshot_identifier"></a> [final\_snapshot\_identifier](#input\_final\_snapshot\_identifier) | The name of your final DB snapshot when the DB cluster is deleted | `any` | `null` | no |
| <a name="input_global_cluster_identifier"></a> [global\_cluster\_identifier](#input\_global\_cluster\_identifier) | The global cluster identifier | `any` | `null` | no |
| <a name="input_hosted_zone_id"></a> [hosted\_zone\_id](#input\_hosted\_zone\_id) | Hosted Route53 DNS Zone | `any` | `null` | no |
| <a name="input_iam_database_authentication_enabled"></a> [iam\_database\_authentication\_enabled](#input\_iam\_database\_authentication\_enabled) | Whether to enable IAM database authentication for the DB cluster | `bool` | `false` | no |
| <a name="input_iam_roles"></a> [iam\_roles](#input\_iam\_roles) | A list of IAM roles to associate with the DB cluster | `list` | `[]` | no |
| <a name="input_integration_additional_encryption_context"></a> [integration\_additional\_encryption\_context](#input\_integration\_additional\_encryption\_context) | Additional encryption context to use when encrypting the data key. | `map` | `{}` | no |
| <a name="input_integration_tags"></a> [integration\_tags](#input\_integration\_tags) | A map of tags to assign to the resource. | `map` | `{}` | no |
| <a name="input_integration_target_arn"></a> [integration\_target\_arn](#input\_integration\_target\_arn) | The ARN of the target service. | `any` | `null` | no |
| <a name="input_iops"></a> [iops](#input\_iops) | The amount of provisioned IOPS for the DB cluster (Required for Multi-AZ DB cluster) | `any` | `null` | no |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | The ARN of the KMS key to use when encrypting data at rest | `any` | `null` | no |
| <a name="input_manage_master_user_password"></a> [manage\_master\_user\_password](#input\_manage\_master\_user\_password) | Whether to manage the master user password | `bool` | `false` | no |
| <a name="input_master_password"></a> [master\_password](#input\_master\_password) | The master password for the database | `any` | `null` | no |
| <a name="input_master_user_secret_kms_key_id"></a> [master\_user\_secret\_kms\_key\_id](#input\_master\_user\_secret\_kms\_key\_id) | The ARN of the KMS key to use when encrypting the master user password | `any` | `null` | no |
| <a name="input_master_username"></a> [master\_username](#input\_master\_username) | The master username for the database | `any` | `null` | no |
| <a name="input_network_type"></a> [network\_type](#input\_network\_type) | The network type to use for the DB cluster | `string` | `"IPV4"` | no |
| <a name="input_port"></a> [port](#input\_port) | The port on which the DB accepts connections | `number` | `3306` | no |
| <a name="input_preferred_backup_window"></a> [preferred\_backup\_window](#input\_preferred\_backup\_window) | The daily time range during which automated backups are created | `string` | `"03:00-04:00"` | no |
| <a name="input_preferred_maintenance_window"></a> [preferred\_maintenance\_window](#input\_preferred\_maintenance\_window) | The weekly time range during which system maintenance can occur | `string` | `"sun:05:00-sun:06:00"` | no |
| <a name="input_proxy_auth_client_password_auth_type"></a> [proxy\_auth\_client\_password\_auth\_type](#input\_proxy\_auth\_client\_password\_auth\_type) | The type of authentication that the RDS Proxy uses for connections from the proxy to the DB | `string` | `"MYSQL_NATIVE_PASSWORD"` | no |
| <a name="input_proxy_auth_description"></a> [proxy\_auth\_description](#input\_proxy\_auth\_description) | The description of the RDS Proxy authentication | `any` | `null` | no |
| <a name="input_proxy_auth_iam_auth"></a> [proxy\_auth\_iam\_auth](#input\_proxy\_auth\_iam\_auth) | Whether to require the IAM authentication for the RDS Proxy | `string` | `"DISABLED"` | no |
| <a name="input_proxy_auth_scheme"></a> [proxy\_auth\_scheme](#input\_proxy\_auth\_scheme) | The type of authentication that the RDS Proxy uses for connections from the proxy to the DB | `string` | `"SECRETS"` | no |
| <a name="input_proxy_auth_secret_arn"></a> [proxy\_auth\_secret\_arn](#input\_proxy\_auth\_secret\_arn) | The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in AWS Secrets Manager | `any` | `null` | no |
| <a name="input_proxy_auth_username"></a> [proxy\_auth\_username](#input\_proxy\_auth\_username) | The username to use for the RDS Proxy | `any` | `null` | no |
| <a name="input_proxy_connection_borrow_timeout"></a> [proxy\_connection\_borrow\_timeout](#input\_proxy\_connection\_borrow\_timeout) | The number of seconds for a proxy to wait for a connection to become available in the connection pool | `number` | `120` | no |
| <a name="input_proxy_debug_logging"></a> [proxy\_debug\_logging](#input\_proxy\_debug\_logging) | Whether to enable debug logging for the RDS Proxy | `bool` | `false` | no |
| <a name="input_proxy_engine_family"></a> [proxy\_engine\_family](#input\_proxy\_engine\_family) | The engine family for the RDS Proxy | `string` | `"MYSQL"` | no |
| <a name="input_proxy_idle_client_timeout"></a> [proxy\_idle\_client\_timeout](#input\_proxy\_idle\_client\_timeout) | The number of seconds that a connection to the proxy can be inactive before the proxy disconnects it | `number` | `1800` | no |
| <a name="input_proxy_init_query"></a> [proxy\_init\_query](#input\_proxy\_init\_query) | The initial SQL statement to run when a new connection is opened | `string` | `"SET x=1, y=2"` | no |
| <a name="input_proxy_max_connections_percent"></a> [proxy\_max\_connections\_percent](#input\_proxy\_max\_connections\_percent) | The maximum size of the connection pool for each target in a target group | `number` | `100` | no |
| <a name="input_proxy_max_idle_connections_percent"></a> [proxy\_max\_idle\_connections\_percent](#input\_proxy\_max\_idle\_connections\_percent) | The maximum size of the connection pool for each target in a target group | `number` | `50` | no |
| <a name="input_proxy_reader_endpoint_tags"></a> [proxy\_reader\_endpoint\_tags](#input\_proxy\_reader\_endpoint\_tags) | A map of tags to assign to the RDS Proxy Reader Endpoint | `map` | `{}` | no |
| <a name="input_proxy_require_tls"></a> [proxy\_require\_tls](#input\_proxy\_require\_tls) | Whether to require Transport Layer Security (TLS) for connections to the proxy | `bool` | `true` | no |
| <a name="input_proxy_role_arn"></a> [proxy\_role\_arn](#input\_proxy\_role\_arn) | The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in AWS Secrets Manager | `any` | `null` | no |
| <a name="input_proxy_session_pinning_filters"></a> [proxy\_session\_pinning\_filters](#input\_proxy\_session\_pinning\_filters) | The criteria that determines whether a new connection should be pinned to the same target | `list` | <pre>[<br>  "EXCLUDE_VARIABLE_SETS"<br>]</pre> | no |
| <a name="input_proxy_tags"></a> [proxy\_tags](#input\_proxy\_tags) | A map of tags to assign to the RDS Proxy | `map` | `{}` | no |
| <a name="input_proxy_vpc_security_group_ids"></a> [proxy\_vpc\_security\_group\_ids](#input\_proxy\_vpc\_security\_group\_ids) | A list of VPC security groups to associate with the RDS Proxy | `list` | `[]` | no |
| <a name="input_proxy_writer_endpoint_tags"></a> [proxy\_writer\_endpoint\_tags](#input\_proxy\_writer\_endpoint\_tags) | A map of tags to assign to the RDS Proxy Writer Endpoint | `map` | `{}` | no |
| <a name="input_reader_subdomain"></a> [reader\_subdomain](#input\_reader\_subdomain) | Route53 Reader Cluster DNS Subdomain | `any` | `null` | no |
| <a name="input_replication_source_identifier"></a> [replication\_source\_identifier](#input\_replication\_source\_identifier) | The identifier of the DB cluster that will act as the source for the Read Replica | `any` | `null` | no |
| <a name="input_restore_to_point_in_time_restore_type"></a> [restore\_to\_point\_in\_time\_restore\_type](#input\_restore\_to\_point\_in\_time\_restore\_type) | The type of restore to be performed | `any` | `null` | no |
| <a name="input_restore_to_point_in_time_source_cluster_identifier"></a> [restore\_to\_point\_in\_time\_source\_cluster\_identifier](#input\_restore\_to\_point\_in\_time\_source\_cluster\_identifier) | The identifier of the DB cluster that will act as the source for the Read Replica | `any` | `null` | no |
| <a name="input_restore_to_point_in_time_use_latest_restorable_time"></a> [restore\_to\_point\_in\_time\_use\_latest\_restorable\_time](#input\_restore\_to\_point\_in\_time\_use\_latest\_restorable\_time) | Whether to use the latest restorable time for the DB cluster | `any` | `null` | no |
| <a name="input_s3_import_bucket_name"></a> [s3\_import\_bucket\_name](#input\_s3\_import\_bucket\_name) | The name of the S3 bucket to use for the S3 import | `any` | `null` | no |
| <a name="input_s3_import_bucket_prefix"></a> [s3\_import\_bucket\_prefix](#input\_s3\_import\_bucket\_prefix) | The prefix for the S3 bucket | `any` | `null` | no |
| <a name="input_s3_import_ingestion_role"></a> [s3\_import\_ingestion\_role](#input\_s3\_import\_ingestion\_role) | The role to use for the S3 import | `any` | `null` | no |
| <a name="input_s3_import_source_engine"></a> [s3\_import\_source\_engine](#input\_s3\_import\_source\_engine) | The source engine for the S3 import | `any` | `null` | no |
| <a name="input_s3_import_source_engine_version"></a> [s3\_import\_source\_engine\_version](#input\_s3\_import\_source\_engine\_version) | The source engine version for the S3 import | `any` | `null` | no |
| <a name="input_serverless_scaling_auto_pause"></a> [serverless\_scaling\_auto\_pause](#input\_serverless\_scaling\_auto\_pause) | Whether to enable the Aurora Serverless auto-pause feature | `bool` | `true` | no |
| <a name="input_serverless_scaling_max_capacity"></a> [serverless\_scaling\_max\_capacity](#input\_serverless\_scaling\_max\_capacity) | The maximum capacity for the Aurora Serverless cluster | `number` | `64` | no |
| <a name="input_serverless_scaling_min_capacity"></a> [serverless\_scaling\_min\_capacity](#input\_serverless\_scaling\_min\_capacity) | The minimum capacity for the Aurora Serverless cluster | `number` | `2` | no |
| <a name="input_serverless_scaling_seconds_until_auto_pause"></a> [serverless\_scaling\_seconds\_until\_auto\_pause](#input\_serverless\_scaling\_seconds\_until\_auto\_pause) | The time, in seconds, before an Aurora Serverless DB cluster is paused | `number` | `300` | no |
| <a name="input_serverless_scaling_timeout_action"></a> [serverless\_scaling\_timeout\_action](#input\_serverless\_scaling\_timeout\_action) | The action to take when the timeout is reached | `string` | `"ForceApplyCapacityChange"` | no |
| <a name="input_serverless_v2_scaling_max_capacity"></a> [serverless\_v2\_scaling\_max\_capacity](#input\_serverless\_v2\_scaling\_max\_capacity) | The maximum capacity for the Aurora Serverless v2 cluster | `number` | `64` | no |
| <a name="input_serverless_v2_scaling_min_capacity"></a> [serverless\_v2\_scaling\_min\_capacity](#input\_serverless\_v2\_scaling\_min\_capacity) | The minimum capacity for the Aurora Serverless v2 cluster | `number` | `2` | no |
| <a name="input_skip_final_snapshot"></a> [skip\_final\_snapshot](#input\_skip\_final\_snapshot) | Determines whether a final DB snapshot is created before the DB cluster is deleted | `bool` | `false` | no |
| <a name="input_snapshot_identifier"></a> [snapshot\_identifier](#input\_snapshot\_identifier) | The identifier for the DB snapshot to restore from | `any` | `null` | no |
| <a name="input_source_region"></a> [source\_region](#input\_source\_region) | The source region for an encrypted replica DB cluster | `any` | `null` | no |
| <a name="input_storage_encrypted"></a> [storage\_encrypted](#input\_storage\_encrypted) | Whether the DB cluster is encrypted | `bool` | `true` | no |
| <a name="input_storage_type"></a> [storage\_type](#input\_storage\_type) | The type of storage to use for the DB cluster (Required for Multi-AZ DB cluster) | `string` | `""` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to add to all resources | `map` | `{}` | no |
| <a name="input_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#input\_vpc\_security\_group\_ids) | A list of VPC security groups to associate with the DB cluster | `list` | `[]` | no |
| <a name="input_writer_subdomain"></a> [writer\_subdomain](#input\_writer\_subdomain) | Route53 Writer Cluster DNS Subdomain | `any` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cluster_arn"></a> [cluster\_arn](#output\_cluster\_arn) | Amazon Resource Name (ARN) of the RDS cluster |
| <a name="output_cluster_availability_zones"></a> [cluster\_availability\_zones](#output\_cluster\_availability\_zones) | Availability zones of the RDS cluster |
| <a name="output_cluster_backup_retention_period"></a> [cluster\_backup\_retention\_period](#output\_cluster\_backup\_retention\_period) | Backup retention period for the RDS cluster |
| <a name="output_cluster_database_name"></a> [cluster\_database\_name](#output\_cluster\_database\_name) | Database name for the RDS cluster |
| <a name="output_cluster_endpoint"></a> [cluster\_endpoint](#output\_cluster\_endpoint) | Endpoint address for the RDS cluster |
| <a name="output_cluster_engine"></a> [cluster\_engine](#output\_cluster\_engine) | Database engine for the RDS cluster |
| <a name="output_cluster_engine_version_actual"></a> [cluster\_engine\_version\_actual](#output\_cluster\_engine\_version\_actual) | Actual database engine version for the RDS cluster |
| <a name="output_cluster_hosted_zone_id"></a> [cluster\_hosted\_zone\_id](#output\_cluster\_hosted\_zone\_id) | Hosted zone ID for the RDS cluster |
| <a name="output_cluster_id"></a> [cluster\_id](#output\_cluster\_id) | RDS cluster ID |
| <a name="output_cluster_identifier"></a> [cluster\_identifier](#output\_cluster\_identifier) | RDS cluster identifier |
| <a name="output_cluster_master_user_secret_kms_key_id"></a> [cluster\_master\_user\_secret\_kms\_key\_id](#output\_cluster\_master\_user\_secret\_kms\_key\_id) | KMS key ID for the master user secret of the RDS cluster |
| <a name="output_cluster_master_user_secret_secret_arn"></a> [cluster\_master\_user\_secret\_secret\_arn](#output\_cluster\_master\_user\_secret\_secret\_arn) | Secret ARN for the master user secret of the RDS cluster |
| <a name="output_cluster_master_user_secret_secret_status"></a> [cluster\_master\_user\_secret\_secret\_status](#output\_cluster\_master\_user\_secret\_secret\_status) | Secret status for the master user secret of the RDS cluster |
| <a name="output_cluster_master_username"></a> [cluster\_master\_username](#output\_cluster\_master\_username) | Master username for the RDS cluster |
| <a name="output_cluster_members"></a> [cluster\_members](#output\_cluster\_members) | List of RDS cluster members |
| <a name="output_cluster_param_group_arn"></a> [cluster\_param\_group\_arn](#output\_cluster\_param\_group\_arn) | The ARN of the DB cluster parameter group. |
| <a name="output_cluster_param_group_id"></a> [cluster\_param\_group\_id](#output\_cluster\_param\_group\_id) | The DB cluster parameter group name. |
| <a name="output_cluster_param_group_tags_all"></a> [cluster\_param\_group\_tags\_all](#output\_cluster\_param\_group\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_cluster_port"></a> [cluster\_port](#output\_cluster\_port) | Port number on which the RDS cluster accepts connections |
| <a name="output_cluster_preferred_backup_window"></a> [cluster\_preferred\_backup\_window](#output\_cluster\_preferred\_backup\_window) | Preferred backup window for the RDS cluster |
| <a name="output_cluster_preferred_maintenance_window"></a> [cluster\_preferred\_maintenance\_window](#output\_cluster\_preferred\_maintenance\_window) | Preferred maintenance window for the RDS cluster |
| <a name="output_cluster_reader_endpoint"></a> [cluster\_reader\_endpoint](#output\_cluster\_reader\_endpoint) | Reader endpoint address for the RDS cluster |
| <a name="output_cluster_replication_source_identifier"></a> [cluster\_replication\_source\_identifier](#output\_cluster\_replication\_source\_identifier) | Replication source identifier for the RDS cluster |
| <a name="output_cluster_resource_id"></a> [cluster\_resource\_id](#output\_cluster\_resource\_id) | RDS cluster resource ID |
| <a name="output_cluster_storage_encrypted"></a> [cluster\_storage\_encrypted](#output\_cluster\_storage\_encrypted) | Specifies whether the RDS cluster storage is encrypted |
| <a name="output_cluster_tags_all"></a> [cluster\_tags\_all](#output\_cluster\_tags\_all) | Map of tags assigned to the RDS cluster, including those inherited from the provider default\_tags configuration block |
| <a name="output_db_activity_stream_id"></a> [db\_activity\_stream\_id](#output\_db\_activity\_stream\_id) | The Amazon Resource Name (ARN) of the DB cluster activity stream. |
| <a name="output_db_activity_stream_kinesis_stream_name"></a> [db\_activity\_stream\_kinesis\_stream\_name](#output\_db\_activity\_stream\_kinesis\_stream\_name) | The name of the Amazon Kinesis data stream to be used for the database activity stream. |
| <a name="output_db_event_subscription_arn"></a> [db\_event\_subscription\_arn](#output\_db\_event\_subscription\_arn) | The ARN of the RDS event notification subscription. |
| <a name="output_db_event_subscription_customer_aws_id"></a> [db\_event\_subscription\_customer\_aws\_id](#output\_db\_event\_subscription\_customer\_aws\_id) | The AWS customer account associated with the RDS event notification subscription. |
| <a name="output_db_event_subscription_id"></a> [db\_event\_subscription\_id](#output\_db\_event\_subscription\_id) | The name of the RDS event notification subscription. |
| <a name="output_db_event_subscription_tags_all"></a> [db\_event\_subscription\_tags\_all](#output\_db\_event\_subscription\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_db_param_group_arn"></a> [db\_param\_group\_arn](#output\_db\_param\_group\_arn) | The ARN of the DB parameter group. |
| <a name="output_db_param_group_id"></a> [db\_param\_group\_id](#output\_db\_param\_group\_id) | The DB parameter group name. |
| <a name="output_db_param_group_tags_all"></a> [db\_param\_group\_tags\_all](#output\_db\_param\_group\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_db_proxy_arn"></a> [db\_proxy\_arn](#output\_db\_proxy\_arn) | The ARN of the RDS proxy. |
| <a name="output_db_proxy_default_target_group_arn"></a> [db\_proxy\_default\_target\_group\_arn](#output\_db\_proxy\_default\_target\_group\_arn) | The ARN of the default target group for the RDS DB Proxy. |
| <a name="output_db_proxy_default_target_group_id"></a> [db\_proxy\_default\_target\_group\_id](#output\_db\_proxy\_default\_target\_group\_id) | The ID of the default target group for the RDS DB Proxy. |
| <a name="output_db_proxy_default_target_group_name"></a> [db\_proxy\_default\_target\_group\_name](#output\_db\_proxy\_default\_target\_group\_name) | The name of the default target group for the RDS DB Proxy. |
| <a name="output_db_proxy_endpoint"></a> [db\_proxy\_endpoint](#output\_db\_proxy\_endpoint) | The endpoint of the RDS proxy. |
| <a name="output_db_proxy_id"></a> [db\_proxy\_id](#output\_db\_proxy\_id) | The ID of the RDS proxy. |
| <a name="output_db_proxy_reader_endpoint"></a> [db\_proxy\_reader\_endpoint](#output\_db\_proxy\_reader\_endpoint) | The endpoint to connect to the reader proxy. |
| <a name="output_db_proxy_reader_endpoint_arn"></a> [db\_proxy\_reader\_endpoint\_arn](#output\_db\_proxy\_reader\_endpoint\_arn) | The Amazon Resource Name (ARN) for the reader proxy endpoint. |
| <a name="output_db_proxy_reader_endpoint_id"></a> [db\_proxy\_reader\_endpoint\_id](#output\_db\_proxy\_reader\_endpoint\_id) | The name of the proxy and proxy endpoint separated by / for the reader endpoint. |
| <a name="output_db_proxy_reader_is_default"></a> [db\_proxy\_reader\_is\_default](#output\_db\_proxy\_reader\_is\_default) | Indicates whether this endpoint is the default endpoint for the reader DB proxy. |
| <a name="output_db_proxy_reader_vpc_id"></a> [db\_proxy\_reader\_vpc\_id](#output\_db\_proxy\_reader\_vpc\_id) | The VPC ID of the reader DB proxy endpoint. |
| <a name="output_db_proxy_tags_all"></a> [db\_proxy\_tags\_all](#output\_db\_proxy\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_db_proxy_target_endpoint"></a> [db\_proxy\_target\_endpoint](#output\_db\_proxy\_target\_endpoint) | Hostname for the target RDS DB Instance. Only returned for RDS\_INSTANCE type. |
| <a name="output_db_proxy_target_id"></a> [db\_proxy\_target\_id](#output\_db\_proxy\_target\_id) | Identifier of db\_proxy\_name, target\_group\_name, target type, and resource identifier separated by forward slashes. |
| <a name="output_db_proxy_target_port"></a> [db\_proxy\_target\_port](#output\_db\_proxy\_target\_port) | Port for the target RDS DB Instance or Aurora DB Cluster. |
| <a name="output_db_proxy_target_rds_resource_id"></a> [db\_proxy\_target\_rds\_resource\_id](#output\_db\_proxy\_target\_rds\_resource\_id) | Identifier representing the DB Instance or DB Cluster target. |
| <a name="output_db_proxy_target_target_arn"></a> [db\_proxy\_target\_target\_arn](#output\_db\_proxy\_target\_target\_arn) | Amazon Resource Name (ARN) for the DB instance or DB cluster. Currently not returned by the RDS API. |
| <a name="output_db_proxy_target_tracked_cluster_id"></a> [db\_proxy\_target\_tracked\_cluster\_id](#output\_db\_proxy\_target\_tracked\_cluster\_id) | DB Cluster identifier for the DB Instance target. |
| <a name="output_db_proxy_target_type"></a> [db\_proxy\_target\_type](#output\_db\_proxy\_target\_type) | Type of target. E.g., RDS\_INSTANCE or TRACKED\_CLUSTER. |
| <a name="output_db_proxy_writer_endpoint"></a> [db\_proxy\_writer\_endpoint](#output\_db\_proxy\_writer\_endpoint) | The endpoint to connect to the writer proxy. |
| <a name="output_db_proxy_writer_endpoint_arn"></a> [db\_proxy\_writer\_endpoint\_arn](#output\_db\_proxy\_writer\_endpoint\_arn) | The Amazon Resource Name (ARN) for the writer proxy endpoint. |
| <a name="output_db_proxy_writer_endpoint_id"></a> [db\_proxy\_writer\_endpoint\_id](#output\_db\_proxy\_writer\_endpoint\_id) | The name of the proxy and proxy endpoint separated by / for the writer endpoint. |
| <a name="output_db_proxy_writer_is_default"></a> [db\_proxy\_writer\_is\_default](#output\_db\_proxy\_writer\_is\_default) | Indicates whether this endpoint is the default endpoint for the writer DB proxy. |
| <a name="output_db_proxy_writer_vpc_id"></a> [db\_proxy\_writer\_vpc\_id](#output\_db\_proxy\_writer\_vpc\_id) | The VPC ID of the writer DB proxy endpoint. |
| <a name="output_dms_source_endpoint_arn"></a> [dms\_source\_endpoint\_arn](#output\_dms\_source\_endpoint\_arn) | ARN for the source DMS endpoint. |
| <a name="output_dms_source_endpoint_tags_all"></a> [dms\_source\_endpoint\_tags\_all](#output\_dms\_source\_endpoint\_tags\_all) | Map of tags assigned to the source DMS endpoint, including those inherited from the provider default\_tags configuration block. |
| <a name="output_dms_target_endpoint_arn"></a> [dms\_target\_endpoint\_arn](#output\_dms\_target\_endpoint\_arn) | ARN for the target DMS endpoint. |
| <a name="output_dms_target_endpoint_tags_all"></a> [dms\_target\_endpoint\_tags\_all](#output\_dms\_target\_endpoint\_tags\_all) | Map of tags assigned to the target DMS endpoint, including those inherited from the provider default\_tags configuration block. |
| <a name="output_rds_cluster_instance_arns"></a> [rds\_cluster\_instance\_arns](#output\_rds\_cluster\_instance\_arns) | Amazon Resource Name (ARN) of cluster instances |
| <a name="output_rds_cluster_instance_availability_zones"></a> [rds\_cluster\_instance\_availability\_zones](#output\_rds\_cluster\_instance\_availability\_zones) | Availability zones of the instances |
| <a name="output_rds_cluster_instance_cluster_identifiers"></a> [rds\_cluster\_instance\_cluster\_identifiers](#output\_rds\_cluster\_instance\_cluster\_identifiers) | RDS Cluster Identifiers |
| <a name="output_rds_cluster_instance_dbi_resource_ids"></a> [rds\_cluster\_instance\_dbi\_resource\_ids](#output\_rds\_cluster\_instance\_dbi\_resource\_ids) | Region-unique, immutable identifiers for the DB instances. |
| <a name="output_rds_cluster_instance_endpoints"></a> [rds\_cluster\_instance\_endpoints](#output\_rds\_cluster\_instance\_endpoints) | DNS addresses for the instances. May not be writable |
| <a name="output_rds_cluster_instance_engine_versions_actual"></a> [rds\_cluster\_instance\_engine\_versions\_actual](#output\_rds\_cluster\_instance\_engine\_versions\_actual) | Actual database engine versions |
| <a name="output_rds_cluster_instance_engines"></a> [rds\_cluster\_instance\_engines](#output\_rds\_cluster\_instance\_engines) | Database engines |
| <a name="output_rds_cluster_instance_identifiers"></a> [rds\_cluster\_instance\_identifiers](#output\_rds\_cluster\_instance\_identifiers) | Instance identifiers |
| <a name="output_rds_cluster_instance_ids"></a> [rds\_cluster\_instance\_ids](#output\_rds\_cluster\_instance\_ids) | Instance IDs |
| <a name="output_rds_cluster_instance_kms_key_ids"></a> [rds\_cluster\_instance\_kms\_key\_ids](#output\_rds\_cluster\_instance\_kms\_key\_ids) | ARNs for the KMS encryption keys if one is set to the cluster. |
| <a name="output_rds_cluster_instance_network_types"></a> [rds\_cluster\_instance\_network\_types](#output\_rds\_cluster\_instance\_network\_types) | Network types of the DB instances. |
| <a name="output_rds_cluster_instance_performance_insights_enabled"></a> [rds\_cluster\_instance\_performance\_insights\_enabled](#output\_rds\_cluster\_instance\_performance\_insights\_enabled) | Specifies whether Performance Insights is enabled or not. |
| <a name="output_rds_cluster_instance_performance_insights_kms_key_ids"></a> [rds\_cluster\_instance\_performance\_insights\_kms\_key\_ids](#output\_rds\_cluster\_instance\_performance\_insights\_kms\_key\_ids) | ARNs for the KMS encryption keys used by Performance Insights. |
| <a name="output_rds_cluster_instance_ports"></a> [rds\_cluster\_instance\_ports](#output\_rds\_cluster\_instance\_ports) | Database ports |
| <a name="output_rds_cluster_instance_storage_encrypted"></a> [rds\_cluster\_instance\_storage\_encrypted](#output\_rds\_cluster\_instance\_storage\_encrypted) | Specifies whether the DB cluster is encrypted. |
| <a name="output_rds_cluster_instance_tags_all"></a> [rds\_cluster\_instance\_tags\_all](#output\_rds\_cluster\_instance\_tags\_all) | Map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_rds_cluster_instance_writers"></a> [rds\_cluster\_instance\_writers](#output\_rds\_cluster\_instance\_writers) | Boolean indicating if this instance is writable. False indicates this instance is a read replica. |
| <a name="output_rds_integration_arn"></a> [rds\_integration\_arn](#output\_rds\_integration\_arn) | ARN of the RDS Integration. |
| <a name="output_rds_integration_id"></a> [rds\_integration\_id](#output\_rds\_integration\_id) | ID of the RDS Integration. |
| <a name="output_rds_integration_tags_all"></a> [rds\_integration\_tags\_all](#output\_rds\_integration\_tags\_all) | A map of tags assigned to the RDS Integration, including those inherited from the provider default\_tags configuration block. |
| <a name="output_route53_reader_fqdn"></a> [route53\_reader\_fqdn](#output\_route53\_reader\_fqdn) | The FQDNs of the Route 53 record. |
| <a name="output_route53_reader_name"></a> [route53\_reader\_name](#output\_route53\_reader\_name) | The names of the Route 53 record. |
| <a name="output_route53_writer_fqdn"></a> [route53\_writer\_fqdn](#output\_route53\_writer\_fqdn) | The FQDNs of the Route 53 record. |
| <a name="output_route53_writer_name"></a> [route53\_writer\_name](#output\_route53\_writer\_name) | The names of the Route 53 record. |
<!-- END_TF_DOCS -->