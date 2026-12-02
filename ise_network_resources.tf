locals {
  network_device_groups = [for group in try(local.ise.network_resources.network_device_groups, []) : {
    name        = try(split("#", group.path)[0] == "All Device Types", false) ? "Device Type#${group.path}#${group.name}" : (try(split("#", group.path)[0] == "All Locations", false) ? "Location#${group.path}#${group.name}" : (try(split("#", group.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${group.path}#${group.name}" : (try(group.path, null) == null ? "${group.name}#${group.name}" : (length(split("#", group.path)) == 1 ? "${group.path}#${group.name}" : "${lookup(local.ndg_type_map, split("#", group.path)[0], split("#", group.path)[0])}#${group.path}#${group.name}"))))
    description = try(group.description, local.defaults.ise.network_resources.network_device_groups.description, null)
    root_group  = try(split("#", group.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", group.path)[0] == "All Locations", false) ? "Location" : (try(split("#", group.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", group.path)) > 1 ? lookup(local.ndg_type_map, split("#", group.path)[0], split("#", group.path)[0]) : split("#", group.path)[0], group.name)))
  }]
}

resource "ise_network_device_group" "network_device_group_0" {
  for_each = { for group in local.network_device_groups : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group
}

locals {
  network_device_groups_children = flatten([for p in try(local.ise.network_resources.network_device_groups, []) : [
    for c in try(p.children, []) : {
      name        = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type#${p.path}#${p.name}#${c.name}" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location#${p.path}#${p.name}#${c.name}" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${p.path}#${p.name}#${c.name}" : (try(p.path, null) == null ? "${p.name}#${p.name}#${c.name}" : (length(split("#", p.path)) == 1 ? "${p.path}#${p.name}#${c.name}" : "${lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0])}#${p.path}#${p.name}#${c.name}"))))
      description = try(c.description, local.defaults.ise.network_resources.network_device_groups.description, null)
      root_group  = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", p.path)) > 1 ? lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0]) : split("#", p.path)[0], p.name)))
    }
  ]])
}

resource "ise_network_device_group" "network_device_group_1" {
  for_each = { for group in local.network_device_groups_children : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group

  depends_on = [ise_network_device_group.network_device_group_0]
}

locals {
  network_device_groups_children_children = flatten([for p in try(local.ise.network_resources.network_device_groups, []) : [
    for c in try(p.children, []) : [
      for c2 in try(c.children, []) : {
        name        = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type#${p.path}#${p.name}#${c.name}#${c2.name}" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location#${p.path}#${p.name}#${c.name}#${c2.name}" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${p.path}#${p.name}#${c.name}#${c2.name}" : (try(p.path, null) == null ? "${p.name}#${p.name}#${c.name}#${c2.name}" : (length(split("#", p.path)) == 1 ? "${p.path}#${p.name}#${c.name}#${c2.name}" : "${lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0])}#${p.path}#${p.name}#${c.name}#${c2.name}"))))
        description = try(c2.description, local.defaults.ise.network_resources.network_device_groups.description, null)
        root_group  = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", p.path)) > 1 ? lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0]) : split("#", p.path)[0], p.name)))
      }
    ]
  ]])
}

resource "ise_network_device_group" "network_device_group_2" {
  for_each = { for group in local.network_device_groups_children_children : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group

  depends_on = [ise_network_device_group.network_device_group_1]
}

locals {
  network_device_groups_children_children_children = flatten([for p in try(local.ise.network_resources.network_device_groups, []) : [
    for c in try(p.children, []) : [
      for c2 in try(c.children, []) : [
        for c3 in try(c2.children, []) : {
          name        = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}" : (try(p.path, null) == null ? "${p.name}#${p.name}#${c.name}#${c2.name}#${c3.name}" : (length(split("#", p.path)) == 1 ? "${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}" : "${lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0])}#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}"))))
          description = try(c.description, local.defaults.ise.network_resources.network_device_groups.description, null)
          root_group  = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", p.path)) > 1 ? lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0]) : split("#", p.path)[0], p.name)))
        }
      ]
    ]
  ]])
}

resource "ise_network_device_group" "network_device_group_3" {
  for_each = { for group in local.network_device_groups_children_children_children : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group

  depends_on = [ise_network_device_group.network_device_group_2]
}

locals {
  network_device_groups_children_children_children_children = flatten([for p in try(local.ise.network_resources.network_device_groups, []) : [
    for c in try(p.children, []) : [
      for c2 in try(c.children, []) : [
        for c3 in try(c2.children, []) : [
          for c4 in try(c3.children, []) : {
            name        = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}" : (try(p.path, null) == null ? "${p.name}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}" : (length(split("#", p.path)) == 1 ? "${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}" : "${lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0])}#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}"))))
            description = try(c.description, local.defaults.ise.network_resources.network_device_groups.description, null)
            root_group  = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", p.path)) > 1 ? lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0]) : split("#", p.path)[0], p.name)))
          }
        ]
      ]
    ]
  ]])
}

resource "ise_network_device_group" "network_device_group_4" {
  for_each = { for group in local.network_device_groups_children_children_children_children : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group

  depends_on = [ise_network_device_group.network_device_group_3]
}

locals {
  network_device_groups_children_children_children_children_children = flatten([for p in try(local.ise.network_resources.network_device_groups, []) : [
    for c in try(p.children, []) : [
      for c2 in try(c.children, []) : [
        for c3 in try(c2.children, []) : [
          for c4 in try(c3.children, []) : [
            for c5 in try(c4.children, []) : {
              name        = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}" : (try(p.path, null) == null ? "${p.name}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}" : (length(split("#", p.path)) == 1 ? "${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}" : "${lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0])}#${p.path}#${p.name}#${c.name}#${c2.name}#${c3.name}#${c4.name}#${c5.name}"))))
              description = try(c.description, local.defaults.ise.network_resources.network_device_groups.description, null)
              root_group  = try(split("#", p.path)[0] == "All Device Types", false) ? "Device Type" : (try(split("#", p.path)[0] == "All Locations", false) ? "Location" : (try(split("#", p.path)[0] == "Is IPSEC Device", false) ? "IPSEC" : try(length(split("#", p.path)) > 1 ? lookup(local.ndg_type_map, split("#", p.path)[0], split("#", p.path)[0]) : split("#", p.path)[0], p.name)))
            }
          ]
        ]
      ]
    ]
  ]])
}

resource "ise_network_device_group" "network_device_group_5" {
  for_each = { for group in local.network_device_groups_children_children_children_children_children : group.name => group }

  name        = each.value.name
  description = each.value.description
  root_group  = each.value.root_group

  depends_on = [ise_network_device_group.network_device_group_4]
}

locals {
  all_network_device_groups = concat(local.network_device_groups, local.network_device_groups_children, local.network_device_groups_children_children, local.network_device_groups_children_children_children, local.network_device_groups_children_children_children_children, local.network_device_groups_children_children_children_children_children)
}

# Build a lookup map from root NDG names to their type prefixes.
# For built-in NDGs, the type is hardcoded (Device Type, Location, IPSEC).
# For custom NDGs with a single-segment path, the path IS the type prefix.
# This allows network_device_groups assignments to dynamically resolve the correct
# ERS API format (e.g., "All Device Groups" -> "Device Group#All Device Groups").
# It is also used to prefix the names of groups whose multi-segment path starts
# with a custom root group (e.g., "All Device Groups#Core" -> "Device Group#...").
locals {
  ndg_type_map = merge(
    { for group in try(local.ise.network_resources.network_device_groups, []) :
      group.name => group.path
      if try(group.path, null) != null && length(split("#", group.path)) == 1
    },
    {
      "All Device Types" = "Device Type"
      "All Locations"    = "Location"
      "Is IPSEC Device"  = "IPSEC"
    }
  )
}

# SNMP settings are only sent when the device itself configures SNMP. Gating on
# device-level keys (not defaults) keeps default polling_interval/trap_query values
# from enabling SNMP on devices that never asked for it. v3 uses username instead
# of a read-only community string, so both are accepted as the trigger.
locals {
  network_device_snmp_configured = {
    for nd in try(local.ise.network_resources.network_devices, []) : nd.name => (
      try(nd.snmp.ro_community, null) != null ||
      try(nd.snmp.username, null) != null ||
      try(nd.snmp.version, null) != null
    )
  }
}

# Workaround for ISE API issue where creating/deleting a network device immediately after creating/deleting a network device group fails
resource "time_sleep" "network_device_group_wait" {
  count = length(try(local.network_device_groups, [])) > 0 ? 1 : 0

  create_duration  = "5s"
  destroy_duration = "5s"

  depends_on = [ise_network_device_group.network_device_group_5]
}

resource "ise_network_device" "network_device" {
  for_each = { for nd in try(local.ise.network_resources.network_devices, []) : nd.name => nd }

  name                                                     = each.value.name
  description                                              = try(each.value.description, local.defaults.ise.network_resources.network_devices.description, null)
  authentication_enable_key_wrap                           = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.enable_key_wrap, local.defaults.ise.network_resources.network_devices.radius.enable_key_wrap, null) : null
  authentication_encryption_key                            = try(each.value.radius.encryption_key_version, local.defaults.ise.network_resources.network_devices.radius.encryption_key_version, null) == null ? (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.encryption_key, local.defaults.ise.network_resources.network_devices.radius.encryption_key, null) : null) : null
  authentication_encryption_key_wo                         = try(each.value.radius.encryption_key_version, local.defaults.ise.network_resources.network_devices.radius.encryption_key_version, null) == null ? null : (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.encryption_key, local.defaults.ise.network_resources.network_devices.radius.encryption_key, null) : null)
  authentication_encryption_key_wo_version                 = try(each.value.radius.encryption_key_version, local.defaults.ise.network_resources.network_devices.radius.encryption_key_version, null)
  authentication_encryption_key_format                     = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.encryption_key_format, local.defaults.ise.network_resources.network_devices.radius.encryption_key_format, null) : null
  authentication_message_authenticator_code_key            = try(each.value.radius.message_authenticator_code_key_version, local.defaults.ise.network_resources.network_devices.radius.message_authenticator_code_key_version, null) == null ? (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.message_authenticator_code_key, local.defaults.ise.network_resources.network_devices.radius.message_authenticator_code_key, null) : null) : null
  authentication_message_authenticator_code_key_wo         = try(each.value.radius.message_authenticator_code_key_version, local.defaults.ise.network_resources.network_devices.radius.message_authenticator_code_key_version, null) == null ? null : (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.message_authenticator_code_key, local.defaults.ise.network_resources.network_devices.radius.message_authenticator_code_key, null) : null)
  authentication_message_authenticator_code_key_wo_version = try(each.value.radius.message_authenticator_code_key_version, local.defaults.ise.network_resources.network_devices.radius.message_authenticator_code_key_version, null)
  authentication_network_protocol                          = try(each.value.authentication_network_protocol, local.defaults.ise.network_resources.network_devices.authentication_network_protocol, null)
  authentication_radius_shared_secret                      = try(each.value.radius.shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.shared_secret_version, null) == null ? try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) : null
  authentication_radius_shared_secret_wo                   = try(each.value.radius.shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.shared_secret_version, null) == null ? null : try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null)
  authentication_radius_shared_secret_wo_version           = try(each.value.radius.shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.shared_secret_version, null)
  authentication_enable_multi_secret                       = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.second_shared_secret, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret, null) != null : null
  authentication_second_radius_shared_secret               = try(each.value.radius.second_shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret_version, null) == null ? (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.second_shared_secret, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret, null) : null) : null
  authentication_second_radius_shared_secret_wo            = try(each.value.radius.second_shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret_version, null) == null ? null : (try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.second_shared_secret, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret, null) : null)
  authentication_second_radius_shared_secret_wo_version    = try(each.value.radius.second_shared_secret_version, local.defaults.ise.network_resources.network_devices.radius.second_shared_secret_version, null)
  authentication_dtls_required                             = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.dtls_required, local.defaults.ise.network_resources.network_devices.radius.dtls_required, null) : null
  coa_port                                                 = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.coa_port, local.defaults.ise.network_resources.network_devices.radius.coa_port, null) : null
  dtls_dns_name                                            = try(each.value.radius.shared_secret, local.defaults.ise.network_resources.network_devices.radius.shared_secret, null) != null ? try(each.value.radius.dtls_dns_name, local.defaults.ise.network_resources.network_devices.radius.dtls_dns_name, null) : null
  ips = try([for i in each.value.ips : {
    ipaddress         = try(i.ip, local.defaults.ise.network_resources.network_devices.ips.ip, null)
    ipaddress_exclude = try(i.ip_exclude, local.defaults.ise.network_resources.network_devices.ips.ip_exclude, null)
    mask              = try(i.mask, local.defaults.ise.network_resources.network_devices.ips.mask, null)
  }], null)
  model_name = try(each.value.model_name, local.defaults.ise.network_resources.network_devices.model_name, null)
  network_device_groups = try(each.value.network_device_groups, null) == null ? null : [
    for group in try(each.value.network_device_groups, []) : contains(keys(local.ndg_type_map), split("#", group)[0]) ? "${local.ndg_type_map[split("#", group)[0]]}#${group}" : (split("#", group)[0] == "DNAC" ? group : "${split("#", group)[0]}#${group}")
  ]
  software_version                                            = try(each.value.software_version, local.defaults.ise.network_resources.network_devices.software_version, null)
  profile_name                                                = try(each.value.profile_name, local.defaults.ise.network_resources.network_devices.profile_name, null)
  snmp_link_trap_query                                        = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.link_trap_query, local.defaults.ise.network_resources.network_devices.snmp.link_trap_query, null) : null
  snmp_mac_trap_query                                         = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.mac_trap_query, local.defaults.ise.network_resources.network_devices.snmp.mac_trap_query, null) : null
  snmp_originating_policy_service_node                        = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.originating_policy_services_node, local.defaults.ise.network_resources.network_devices.snmp.originating_policy_services_node, null) : null
  snmp_polling_interval                                       = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.polling_interval, local.defaults.ise.network_resources.network_devices.snmp.polling_interval, null) : null
  snmp_ro_community                                           = try(each.value.snmp.ro_community, local.defaults.ise.network_resources.network_devices.snmp.ro_community, null)
  snmp_version                                                = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.version, local.defaults.ise.network_resources.network_devices.snmp.version, null) : null
  snmp_username                                               = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.username, local.defaults.ise.network_resources.network_devices.snmp.username, null) : null
  snmp_security_level                                         = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.security_level, local.defaults.ise.network_resources.network_devices.snmp.security_level, null) : null
  snmp_auth_protocol                                          = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.auth_protocol, local.defaults.ise.network_resources.network_devices.snmp.auth_protocol, null) : null
  snmp_auth_password                                          = try(each.value.snmp.auth_password_version, local.defaults.ise.network_resources.network_devices.snmp.auth_password_version, null) == null ? (local.network_device_snmp_configured[each.key] ? try(each.value.snmp.auth_password, local.defaults.ise.network_resources.network_devices.snmp.auth_password, null) : null) : null
  snmp_auth_password_wo                                       = try(each.value.snmp.auth_password_version, local.defaults.ise.network_resources.network_devices.snmp.auth_password_version, null) == null ? null : (local.network_device_snmp_configured[each.key] ? try(each.value.snmp.auth_password, local.defaults.ise.network_resources.network_devices.snmp.auth_password, null) : null)
  snmp_auth_password_wo_version                               = try(each.value.snmp.auth_password_version, local.defaults.ise.network_resources.network_devices.snmp.auth_password_version, null)
  snmp_privacy_protocol                                       = local.network_device_snmp_configured[each.key] ? try(each.value.snmp.privacy_protocol, local.defaults.ise.network_resources.network_devices.snmp.privacy_protocol, null) : null
  snmp_privacy_password                                       = try(each.value.snmp.privacy_password_version, local.defaults.ise.network_resources.network_devices.snmp.privacy_password_version, null) == null ? (local.network_device_snmp_configured[each.key] ? try(each.value.snmp.privacy_password, local.defaults.ise.network_resources.network_devices.snmp.privacy_password, null) : null) : null
  snmp_privacy_password_wo                                    = try(each.value.snmp.privacy_password_version, local.defaults.ise.network_resources.network_devices.snmp.privacy_password_version, null) == null ? null : (local.network_device_snmp_configured[each.key] ? try(each.value.snmp.privacy_password, local.defaults.ise.network_resources.network_devices.snmp.privacy_password, null) : null)
  snmp_privacy_password_wo_version                            = try(each.value.snmp.privacy_password_version, local.defaults.ise.network_resources.network_devices.snmp.privacy_password_version, null)
  tacacs_connect_mode_options                                 = try(each.value.tacacs.shared_secret, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret, null) != null ? try(each.value.tacacs.connect_mode_options, local.defaults.ise.network_resources.network_devices.tacacs.connect_mode_options, null) : null
  tacacs_shared_secret                                        = try(each.value.tacacs.shared_secret_version, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret_version, null) == null ? try(each.value.tacacs.shared_secret, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret, null) : null
  tacacs_shared_secret_wo                                     = try(each.value.tacacs.shared_secret_version, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret_version, null) == null ? null : try(each.value.tacacs.shared_secret, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret, null)
  tacacs_shared_secret_wo_version                             = try(each.value.tacacs.shared_secret_version, local.defaults.ise.network_resources.network_devices.tacacs.shared_secret_version, null)
  trustsec_coa_source_host                                    = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.coa_source_host, local.defaults.ise.network_resources.network_devices.trust_sec.coa_source_host, null) : null
  trustsec_device_id                                          = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null)
  trustsec_device_password                                    = try(each.value.trust_sec.device_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.device_password_version, null) == null ? (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.device_password, local.defaults.ise.network_resources.network_devices.trust_sec.device_password, null) : null) : null
  trustsec_device_password_wo                                 = try(each.value.trust_sec.device_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.device_password_version, null) == null ? null : (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.device_password, local.defaults.ise.network_resources.network_devices.trust_sec.device_password, null) : null)
  trustsec_device_password_wo_version                         = try(each.value.trust_sec.device_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.device_password_version, null)
  trustsec_rest_api_username                                  = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.rest_api_username, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_username, null) : null
  trustsec_rest_api_password                                  = try(each.value.trust_sec.rest_api_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_password_version, null) == null ? (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.rest_api_password, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_password, null) : null) : null
  trustsec_rest_api_password_wo                               = try(each.value.trust_sec.rest_api_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_password_version, null) == null ? null : (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.rest_api_password, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_password, null) : null)
  trustsec_rest_api_password_wo_version                       = try(each.value.trust_sec.rest_api_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.rest_api_password_version, null)
  trustsec_enable_mode_password                               = try(each.value.trust_sec.enable_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.enable_mode_password_version, null) == null ? (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.enable_mode_password, local.defaults.ise.network_resources.network_devices.trust_sec.enable_mode_password, null) : null) : null
  trustsec_enable_mode_password_wo                            = try(each.value.trust_sec.enable_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.enable_mode_password_version, null) == null ? null : (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.enable_mode_password, local.defaults.ise.network_resources.network_devices.trust_sec.enable_mode_password, null) : null)
  trustsec_enable_mode_password_wo_version                    = try(each.value.trust_sec.enable_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.enable_mode_password_version, null)
  trustsec_exec_mode_password                                 = try(each.value.trust_sec.exec_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_password_version, null) == null ? (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.exec_mode_password, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_password, null) : null) : null
  trustsec_exec_mode_password_wo                              = try(each.value.trust_sec.exec_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_password_version, null) == null ? null : (try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.exec_mode_password, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_password, null) : null)
  trustsec_exec_mode_password_wo_version                      = try(each.value.trust_sec.exec_mode_password_version, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_password_version, null)
  trustsec_exec_mode_username                                 = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.exec_mode_username, local.defaults.ise.network_resources.network_devices.trust_sec.exec_mode_username, null) : null
  trustsec_include_when_deploying_sgt_updates                 = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.include_when_deploying_sgt_updates, local.defaults.ise.network_resources.network_devices.trust_sec.include_when_deploying_sgt_updates, null) : null
  trustsec_download_environment_data_every_x_seconds          = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.download_environment_data_every_x_seconds, local.defaults.ise.network_resources.network_devices.trust_sec.download_environment_data_every_x_seconds, null) : null
  trustsec_download_peer_authorization_policy_every_x_seconds = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.download_peer_authorization_policy_every_x_seconds, local.defaults.ise.network_resources.network_devices.trust_sec.download_peer_authorization_policy_every_x_seconds, null) : null
  trustsec_download_sgacl_lists_every_x_seconds               = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.download_sgacl_lists_every_x_seconds, local.defaults.ise.network_resources.network_devices.trust_sec.download_sgacl_lists_every_x_seconds, null) : null
  trustsec_other_sga_devices_to_trust_this_device             = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.other_sga_devices_to_trust_this_device, local.defaults.ise.network_resources.network_devices.trust_sec.other_sga_devices_to_trust_this_device, null) : null
  trustsec_re_authentication_every_x_seconds                  = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.re_authentication_every_x_seconds, local.defaults.ise.network_resources.network_devices.trust_sec.re_authentication_every_x_seconds, null) : null
  trustsec_send_configuration_to_device                       = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.send_configuration_to_device, local.defaults.ise.network_resources.network_devices.trust_sec.send_configuration_to_device, null) : null
  trustsec_send_configuration_to_device_using                 = try(each.value.trust_sec.device_id, local.defaults.ise.network_resources.network_devices.trust_sec.device_id, null) != null ? try(each.value.trust_sec.send_configuration_to_device_using, local.defaults.ise.network_resources.network_devices.trust_sec.send_configuration_to_device_using, null) : null

  depends_on = [ise_network_device_group.network_device_group_5, time_sleep.network_device_group_wait]
}
