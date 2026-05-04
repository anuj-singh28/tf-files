provider "kubernetes" {
  config_path = "~/.kube/config"
  config_context = "minikube" 
  # here config_context contains the context whuch we are using for our kubernetes. We can get that by using command kubectx
}

resource "kubernetes_namespace_v1" "anuj" {
  metadata {
    name = "anuj"
  }
}

resource "kubernetes_deployment_v1" "loki" {
  metadata {
    name = "loki"
    labels = {
      app = "loki"
    }
    namespace = "anuj"
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = "loki"
      }
    }

    template {
      metadata {
        labels = {
          app = "loki"
        }
      }

      spec {
        container {
          image = "nginx:1.21.6"
          name  = "loki"

        }
      }
    }
  }
}
resource "kubernetes_service_v1" "loki" {
  metadata {
    name = "loki"
    namespace = "anuj"
  }

  spec {
    selector = {
      app = "loki"
    }

    port {
      port        = 80      
      target_port = 80      
    }

    type = "LoadBalancer"
  }
}