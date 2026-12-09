resource "azurerm_spring_cloud_builder" "spring_cloud_builders" {
  for_each = var.spring_cloud_builders

  name                    = each.value.name
  spring_cloud_service_id = each.value.spring_cloud_service_id

  dynamic "build_pack_group" {
    for_each = each.value.build_pack_group
    content {
      build_pack_ids = build_pack_group.value.build_pack_ids
      name           = build_pack_group.value.name
    }
  }

  stack {
    id      = each.value.stack.id
    version = each.value.stack.version
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

