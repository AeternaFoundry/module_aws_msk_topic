resource "aws_msk_topic" "msk_topics" {
  for_each = var.msk_topics

  cluster_arn        = each.value.cluster_arn
  name               = each.value.name
  partition_count    = each.value.partition_count
  replication_factor = each.value.replication_factor
  configs            = each.value.configs
  region             = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

