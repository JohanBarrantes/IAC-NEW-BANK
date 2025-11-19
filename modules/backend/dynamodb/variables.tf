variable "table_name" { type = string }
variable "hash_key" { type = string }
variable "tags" { 
    type = map(string) 
    default = {} 
}
variable "global_secondary_indexes" {
  type    = list(any)
  default = []
}
