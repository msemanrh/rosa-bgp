#!/bin/bash

# patch network operator to enable routeAdvertisements
oc patch Network.operator.openshift.io cluster --type=merge -p='{"spec":{"additionalRoutingCapabilities": {"providers": ["FRR"]}, "defaultNetwork":{"ovnKubernetesConfig":{"routeAdvertisements":"Enabled"}}}}'
echo "waiting 60s for openshift-frr-k8s namespace to become available"
sleep 60

echo "apply config for router1"
cat << EOF | oc apply -f -
apiVersion: frrk8s.metallb.io/v1beta1
kind: FRRConfiguration
metadata:
  name: router1
  namespace: openshift-frr-k8s
spec:
  nodeSelector:
    matchLabels:
      bgp_router_subnet: "1"
  bgp:
    routers:
    - asn: `echo $(terraform output -raw rosa_bgp_asn)`
      neighbors:
      - address: `echo $(terraform output -raw vpc1-rs1-subnet1-ep1_ip)`
        asn: `echo $(terraform output -raw vpc1-rs1-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
      - address: `echo $(terraform output -raw vpc1-rs1-subnet1-ep2_ip)`
        asn: `echo $(terraform output -raw vpc1-rs1-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
EOF


echo "apply config for router2"
cat << EOF | oc apply -f -
apiVersion: frrk8s.metallb.io/v1beta1
kind: FRRConfiguration
metadata:
  name: router2
  namespace: openshift-frr-k8s
spec:
  nodeSelector:
    matchLabels:
      bgp_router_subnet: "2"
  bgp:
    routers:
    - asn: `echo $(terraform output -raw rosa_bgp_asn)`
      neighbors:
      - address: `echo $(terraform output -raw vpc1-rs2-subnet2-ep1_ip)`
        asn: `echo $(terraform output -raw vpc1-rs2-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
      - address: `echo $(terraform output -raw vpc1-rs2-subnet2-ep2_ip)`
        asn: `echo $(terraform output -raw vpc1-rs2-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
EOF


echo "apply config for router3"
cat << EOF | oc apply -f -
apiVersion: frrk8s.metallb.io/v1beta1
kind: FRRConfiguration
metadata:
  name: router3
  namespace: openshift-frr-k8s
spec:
  nodeSelector:
    matchLabels:
      bgp_router_subnet: "3"
  bgp:
    routers:
    - asn: `echo $(terraform output -raw rosa_bgp_asn)`
      neighbors:
      - address: `echo $(terraform output -raw vpc1-rs3-subnet3-ep1_ip)`
        asn: `echo $(terraform output -raw vpc1-rs3-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
      - address: `echo $(terraform output -raw vpc1-rs3-subnet3-ep2_ip)`
        asn: `echo $(terraform output -raw vpc1-rs3-asn)`
        disableMP: true
        toReceive:
          allowed:
            mode: all
EOF
