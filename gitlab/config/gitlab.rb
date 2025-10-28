## GitLab base configuration  
external_url 'http://gitlab.local' 
letsencrypt['enable'] = false

## Disable unused components to save memory 
gitlab_rails['gitlab_default_projects_features_builds'] = false
gitlab_rails['gitlab_default_projects_features_container_registry'] = true
gitlab_rails['gitlab_default_projects_features_issues'] = false
gitlab_rails['gitlab_default_projects_features_merge_requests'] = false 
gitlab_rails['gitlab_default_projects_features_wiki'] = false 
gitlab_rails['gitlab_default_projects_features_snippets'] = false 
gitlab_rails['usage_ping_enabled'] = false 
gitlab_rails['gitlab_kas_enabled'] = false 
gitlab_rails['gitlab_https'] = true 
gitlab_rails['gitlab_shell_ssh_port'] = 2222
gitlab_rails['registry_insecure'] = true
gitlab_rails['registry_enabled'] = true

## Disable monitoring 
prometheus_monitoring['enable'] = false 
#grafana['enable'] = false 
alertmanager['enable'] = false 
gitlab_exporter['enable'] = false 

## Sidekiq (background jobs) 
sidekiq['concurrency'] = 5


## PostgreSQL tuning 
postgresql['shared_buffers'] = "256MB" 
postgresql['max_connections'] = 100 
postgresql['work_mem'] = "4MB" 
postgresql['maintenance_work_mem'] = "64MB" 


## Redis tuning redis['maxmemory'] = "512mb" 
redis['maxmemory_policy'] = "allkeys-lru" 


## Puma (Rails web server) 
puma['worker_processes'] = 2 
puma['threads_min'] = 2
puma['threads_max'] = 4 


## NGINX 
nginx['listen_https'] = false
registry_nginx['listen_https'] = false
nginx['worker_processes'] = 2 
nginx['worker_connections'] = 1024 
nginx['listen_port'] = 80 


# HTTP inside container 

## Registry (Docker image storage) 
registry_external_url 'http://registry.gitlab.local' 
registry['enable'] = true 
registry['internal_api_url'] = "http://localhost:5050"
registry['registry_http_addr'] = "0.0.0.0:5050"

## Disable email and CI/CD runners (external runners only) 
gitlab_ci['enable'] = false 
gitlab_rails['smtp_enable'] = false 
gitlab_pages['enable'] = false

 
## Gitaly concurrency limits 
#gitaly['concurrency'] = [ { 'rpc' => "/gitaly.SmartHTTPService/PostUploadPack", 'max_per_repo' => 2 }, { 'rpc' => "/gitaly.SSHService/SSHUploadPack", 'max_per_repo' => 2 } ]