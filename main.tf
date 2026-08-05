terraform { 
  cloud { 
    hostname = "terrakube-api.platform.local"
    organization = "aws" 

    workspaces { 
      name = "test" 
    } 
  } 
} 

# This resource will destroy (potentially immediately) after null_resource.next
resource "null_resource" "previous12" {}

resource "time_sleep" "wait_5_seconds" {
  depends_on = [null_resource.previous]

  create_duration = "5s"
}

# This resource will create (at least) 30 seconds after null_resource.previous
resource "null_resource" "next" {
  depends_on = [time_sleep.wait_5_seconds]
}