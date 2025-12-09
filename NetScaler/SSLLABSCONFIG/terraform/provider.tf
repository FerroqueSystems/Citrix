
terraform {
    required_providers {
        citrixadc = {
        source = "citrix/citrixadc"
        }
    }
}

provider "citrixadc" {
    endpoint = "http://10.200.107.31"
    username = "webinar"
    password = "D3m0M3N0w!"
    insecure_skip_verify = true
}
    