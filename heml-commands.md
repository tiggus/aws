


helm list -A
helm history <release_name> -n <namespace>
helm install istio-ingress istio/gateway -n istio-ingress --wait --dry-run
helm uninstall istio-ingress 
helm install istio-ingress --dry-run --debug
helm uninstall istio-ingress 
namespace="istio-ingress"
kubectl get deployment -n $namespace
kubectl describe deployment  <deployment_id_found_in_previos_step>
kubectl get rs
kubectl describe rs <resource_set_id_found_in_previos_step>
kubectl get pods
kubectl describe pods <pod_id_found_in_previos_step>
