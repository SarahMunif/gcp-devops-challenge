module "app-template" {
  source          = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/compute-vm?ref=v60.0.0"
  project_id      = var.project_id
  zone            = var.zone
  name            = var.app_name
  tags            = ["app"]
  create_template = {}

  network_interfaces = [{
    network    = var.network_self_link
    subnetwork = var.restricted_subnet_self_link
  }]

  service_account = {
    auto_create = true
  }

  metadata = {
    enable-oslogin = "TRUE"
    REDIS_HOST     = var.redis_host
    REDIS_PORT     = tostring(var.redis_port)
    APP_PORT       = tostring(var.app_port)
  }
    metadata_startup_script = file("${path.module}/../../../scripts/startup.sh")
}

module "app-mig" {
  source            = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/compute-mig?ref=v60.0.0"
  project_id        = var.project_id
  location          = var.region
  name              = "app-mig"
  instance_template = module.app-template.template.self_link

  named_ports = {
    http = var.app_port
  }

  health_check_config = {
    enable_logging = true
    http = {
      port         = var.app_port
      request_path = "/"
    }
  }

  auto_healing_policies = {
    initial_delay_sec = 180
  }

  autoscaler_config = {
    min_replicas    = 2
    max_replicas    = 4
    cooldown_period = 60
    scaling_signals = {
      cpu_utilization = {
        target = 0.70
      }
    }
  }

  update_policy = {
    minimal_action  = "REPLACE"
    type            = "PROACTIVE"
    max_surge       = { fixed = 3 }
    max_unavailable = { fixed = 0 }
  }
}
module "lb-address" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-address?ref=v60.0.0"
  project_id = var.project_id
  global_addresses = {
    "${var.lb_name}-ip" = {}
  }
}
module "alb" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-lb-app-ext?ref=v60.0.0"
  project_id = var.project_id
  name       = var.lb_name
  forwarding_rules_config = {
    "" = {
      address = module.lb-address.global_addresses["${var.lb_name}-ip"].address
    }
  }
  backend_service_configs = {
    default = {
      backends = [
        { group = module.app-mig.group_manager.instance_group }
      ]
    }
  }
}