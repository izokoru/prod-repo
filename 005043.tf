resource "kubernetes_deployment" "web" {
  spec {
    template {
      spec {
        container {
          name = "web"
          
          image = "nginx:1.27.0-alpine"
        }
        container {
          name = "fixed"
          
          image = "nginx:1.30.8-alpine"
        }
        container {
          name = "moving"
          
          image = "nginx:${var.nginx_version}"
        }
      }
    }
  }
}

resource "docker_image" "nginx" {
  
  name = "nginxinc/nginx-unprivileged:1.30.6"
}

resource "docker_container" "nginx" {
  name = "nginx"
  
  image = "nginx:1.24"
}

resource "docker_image" "fixed" {
  
  name = "nginx:1.31.10"
}
