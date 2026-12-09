variable "workspaces_connection_aliases" {
  description = <<EOT
Map of workspaces_connection_aliases, attributes below
Required:
    - connection_string
Optional:
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    connection_string = string
    region            = optional(string)
    tags              = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

