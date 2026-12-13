plugin "terraform" {
  enabled = true
  preset  = "recommended"
}

# These three are not in the recommended preset. A variable or output without
# a description, or a name that isn't snake_case, should fail CI.
rule "terraform_documented_variables" {
  enabled = true
}

rule "terraform_documented_outputs" {
  enabled = true
}

rule "terraform_naming_convention" {
  enabled = true
}
