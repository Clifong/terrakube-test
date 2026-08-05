terraform { 
  cloud { 
    hostname = "terrakube-api.platform.local"
    organization = "aws" 

    workspaces { 
      name = "test" 
    } 
  } 
} 


resource "null_resource" "previous12" {}

resource "null_resource" "next11112" {}