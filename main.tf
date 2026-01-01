# Read Users, Roles from YAML file
locals {
  # Read users.yaml → decode YAML → access the "users" list
  user_data = yamldecode(file("./users.yaml")).users

  # Build a flat list of { username, role } pairs
  user_role_pair = flatten([ for user in local.user_data : [for role in user.roles : {
        username = user.username
        role     = role
      }
    ]])
}

# Create IAM Users (one per username).
resource "aws_iam_user" "users" {
  for_each = toset(local.user_data[*].username)
  name = each.value
}

# Create login profiles (console passwords)
resource "aws_iam_user_login_profile" "profile" {
  for_each = aws_iam_user.users
  user = each.value.name
  password_length = 12

  lifecycle {
    ignore_changes = [
      password_length,
      password_reset_required,
      pgp_key,
    ]
  }
}

# Attach IAM Policies to Users based on YAML roles
resource "aws_iam_user_policy_attachment" "main" {

  for_each = {
    for pair in local.user_role_pair :
    "${pair.username}-${pair.role}" => pair
  }
  user = aws_iam_user.users[each.value.username].name
  policy_arn = "arn:aws:iam::aws:policy/${each.value.role}"
}
