module "lab_vended_account" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "adeleger+7@amazon.com"
    AccountName               = "aft-lab-vended"
    ManagedOrganizationalUnit = "Sandbox"
    SSOUserEmail              = "adeleger@amazon.com"
    SSOUserFirstName          = "Lab"
    SSOUserLastName           = "Vended"
  }

  account_tags = {
    managed_by  = "AFT"
    environment = "lab"
    purpose     = "state-file-loss-test"
  }

  change_management_parameters = {
    change_requested_by = "engineer-lab"
    change_reason       = "Testing AFT state file loss and recovery scenario"
  }

  custom_fields = {}

  account_customizations_name = ""
}
