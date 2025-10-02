locals {
  
  # Credentials
  master_password = var.manage_master_user_password ? var.manage_master_user_password : var.master_password
  manage_master_user_password = var.manage_master_user_password ? true : null
  
  # Checks
  is_multi_az    = length(var.cluster_instances) >= 2
  is_provisioned = var.database_type == "provisioned"
  
  # Multi-AZ && Provisioned
  db_cluster_instance_class = local.is_multi_az && local.is_provisioned ? var.db_cluster_instance_class : null
  allocated_storage         = local.is_multi_az && local.is_provisioned ? var.allocated_storage : null
  storage_type              = local.is_multi_az && local.is_provisioned ? var.storage_type : null
  iops                      = local.is_multi_az && local.is_provisioned ? var.iops : null

  # Cluster/DB Param Groups
  cluster_param_group_name = var.cluster_param_group_name != null ? var.cluster_param_group_name : "${var.cluster_identifier}-cluster-param-group"
  db_param_group_name = var.db_param_group_name != null ? var.db_param_group_name : "${var.cluster_identifier}-db-param-group"

  # Backup & Restore
  final_snapshot_identifier = var.final_snapshot_identifier != null ? var.final_snapshot_identifier : "${var.cluster_identifier}-final-snapshot"

  # cluster instances (Turn var into map)
  cluster_instances_map = { for idx, instance in var.cluster_instances : idx => instance }

  # Route53
  writer_endpoint = lower(
    var.enable_db_proxy ? aws_db_proxy_endpoint.writer_endpoint[0].endpoint :
    (var.writer_subdomain != null ? "${var.writer_subdomain}.${var.domain_name}" : "${var.cluster_identifier}-writer-${data.aws_region.current.name}.${var.domain_name}")
  )

  reader_endpoint = lower(
    var.enable_db_proxy ? aws_db_proxy_endpoint.reader_endpoint[0].endpoint :
    (var.reader_subdomain != null ? "${var.reader_subdomain}.${var.domain_name}" : "${var.cluster_identifier}-reader-${data.aws_region.current.name}.${var.domain_name}")
  )


}