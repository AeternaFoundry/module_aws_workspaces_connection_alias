resource "aws_workspaces_connection_alias" "workspaces_connection_aliases" {
  for_each = var.workspaces_connection_aliases

  connection_string = each.value.connection_string
  region            = each.value.region
  tags              = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

