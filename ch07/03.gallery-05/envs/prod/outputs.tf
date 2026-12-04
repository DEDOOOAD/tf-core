output "module" {
  value = {
    workload = module.workload 
    network  = module.network
  }
}

output "platform_db" {
  value = module.platform
  
  sensitive = true
}