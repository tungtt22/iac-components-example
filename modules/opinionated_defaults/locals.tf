locals {
  opinionated_defaults = {
    low : {
      vnet : {
        subnets = [

        ]
      }
      log_analytics : {
        reservation_capacity_in_gb_per_day = null
        retention_in_days                  = 30
        sku                                = "PerGB2018"
      }
      search_service : {
        sku             = "basic"
        partition_count = 1
        replica_count   = 1
      }
      acr : {
        sku           = "Basic"
        admin_enabled = true
      }
      signal_r : {
        sku = {
          name     = "Standard_S1"
          capacity = 1
        }
        service_mode = "Serverless"
      }
      virtual_machine : {
        windows-11-enterprise : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
        }
        windows-desktop-11 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-avd"
            version   = "latest"
          }
        }
        windows-desktop-11-ent : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-ent"
            version   = "latest"
          }
        }
        windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2019-Datacenter"
            version   = "latest"
          }
        }
        windows-server-2022 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2022-datacenter-azure-edition"
            version   = "latest"
          }
        }
        standard-windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
        }
        linux-redhat-9 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "RedHat"
            offer     = "RHEL"
            sku       = "93-gen2"
            version   = "latest"
          }
        }
        linux-ubuntu-2204 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
          }
        }
      }
      key_vault : {
        sku_name : "standard"
        retention : 90
      }
      redis : {
        capacity : 2
        family : "C"
        sku_name : "Standard"
      }
      db_sqlserver : {
        sku_name : "GP_S_Gen5_1"
        max_size_gb : 10
        min_capacity : 0.5
        audit_enabled : false
      }
      db_postgres : {
        sku_name : "B_Standard_B1ms"
        server_version : "12"
        storage_mb : 65536
      }
      low-container : {
        memory : 1
        vCPU : 1
      }
      high-container : {
        memory : 2
        vCPU : 2
      }
      container-reg : {
        sku : "Standard"
      }
      password : {
        pwd_length : 32
        pwd_special : true
      }
      storage_account : {
        kind : "StorageV2"
        tier : "Standard"
        access : "Hot"
        redundancy : "LRS"
        container_access_type : "private"
      }
      load_balancer : {
        sku : "Standard"
      }
    }
    medium : {
      log_analytics : {
        reservation_capacity_in_gb_per_day = null
        retention_in_days                  = 30
        sku                                = "PerGB2018"
      }
      search_service : {
        sku             = "basic"
        partition_count = 1
        replica_count   = 1
      }
      virtual_machine : {
        windows-11-enterprise : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
        }
        windows-desktop-11 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-avd"
            version   = "latest"
          }
        }
        windows-desktop-11-ent : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-ent"
            version   = "latest"


          }
        }
        windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2019-Datacenter"
            version   = "latest"
          }
        }
        windows-server-2022 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2022-datacenter-azure-edition"
            version   = "latest"
          }
        }
        standard-windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
        }

        linux-redhat-9 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "RedHat"
            offer     = "RHEL"
            sku       = "93-gen2"
            version   = "latest"
          }
        }
        linux-ubuntu-2204 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
          }
        }
      }
      key_vault : {
        sku_name : "standard"
        retention : 90
      }
      redis : {
        capacity : 2
        family : "C"
        sku_name : "Standard"
      }
      db_sqlserver : {
        sku_name : "GP_S_Gen5_1"
        max_size_gb : 25
        min_capacity : 1
        audit_enabled : true
      }
      db_postgres : {
        sku_name : "GP_Gen5_4"
        server_version : "11"
        storage_mb : 50 * 1024
      }
      low-container : {
        memory : 1
        vCPU : 1
      }
      high-container : {
        memory : 2
        vCPU : 2
      }
      container-reg : {
        sku : "Standard"
      }
      password : {
        pwd_length : 32
        pwd_special : true
      }
      storage_account : {
        kind : "StorageV2"
        tier : "Standard"
        access : "Hot"
        redundancy : "LRS"
        container_access_type : "private"
      }
      load_balancer : {
        sku : "Standard"
      }
    }
    high : {
      log_analytics : {
        reservation_capacity_in_gb_per_day = null
        retention_in_days                  = 30
        sku                                = "PerGB2018"
      }
      search_service : {
        sku             = "basic"
        partition_count = 1
        replica_count   = 2
      }
      virtual_machine : {
        windows-11-enterprise : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
        }
        windows-desktop-11 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-avd"
            version   = "latest"
          }
        }
        windows-desktop-11-ent : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Client"
          storage_account_type = "StandardSSD_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsDesktop"
            offer     = "windows-11"
            sku       = "win11-22h2-ent"
            version   = "latest"


          }
        }
        windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2019-Datacenter"
            version   = "latest"
          }
        }
        windows-server-2022 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "MicrosoftWindowsServer"
            offer     = "WindowsServer"
            sku       = "2022-datacenter-azure-edition"
            version   = "latest"
          }
        }
        standard-windows-server-2019 : {
          size                 = "Standard_B2ms"
          license_type         = "Windows_Server"
          storage_account_type = "Standard_LRS"
          disk_size_gb         = "128"
        }

        linux-redhat-9 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "RedHat"
            offer     = "RHEL"
            sku       = "93-gen2"
            version   = "latest"
          }
        }
        linux-ubuntu-2204 : {
          size                 = "Standard_B2ms"
          storage_account_type = "Premium_LRS"
          disk_size_gb         = "128"
          source_image = {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
          }
        }
      }
      key_vault : {
        sku_name : "standard"
        retention : 90
      }
      redis : {
        capacity : 2
        family : "C"
        sku_name : "Standard"
      }
      db_sqlserver : {
        sku_name : "GP_S_Gen5_1"
        max_size_gb : 100
        min_capacity : 2
        audit_enabled : true
      }
      db_postgres : {
        sku_name : "GP_Gen5_4"
        server_version : "11"
        storage_mb : 50 * 1024
      }
      low-container : {
        memory : 1
        vCPU : 1
      }
      high-container : {
        memory : 2
        vCPU : 2
      }
      container-reg : {
        sku : "Standard"
      }
      password : {
        pwd_length : 32
        pwd_special : true
      }
      storage_account : {
        kind : "StorageV2"
        tier : "Standard"
        access : "Hot"
        redundancy : "LRS"
        container_access_type : "private"
      }
      load_balancer : {
        sku : "Gateway"
      }
    }
  }
}
