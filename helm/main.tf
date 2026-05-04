provider "helm" {
  kubernetes = {
    config_path    = "~/.kube/config"
    config_context = "minikube"
  }
}

resource "helm_release" "freya" {
  name = "freya"
  chart = "nginx-ingress-controller"
  
}