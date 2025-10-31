#!/bin/sh
#
# load-k8s-configs.sh based on https://medium.com/@alexgued3s/multiple-kubeconfigs-no-problem-f6be646fc07d
#
# Loads all k8s config files from ~/.kube/config-files
#
# christoph@leygraf.de 2021-05-08 
#
# If there's already a kubeconfig file in ~/.kube/config it will import that too and all the contexts
DEFAULT_KUBECONFIG_FILE="$HOME/.kube/config"
if test -f "${DEFAULT_KUBECONFIG_FILE}"
then
  echo "$DEFAULT_KUBECONFIG_FILE added"
  export KUBECONFIG="$DEFAULT_KUBECONFIG_FILE"
fi
# Your additional kubeconfig files should be inside ~/.kube/config-files
ADD_KUBECONFIG_FILES="$HOME/.kube/config-files"
mkdir -p "${ADD_KUBECONFIG_FILES}"
OIFS="$IFS"
IFS=$'\n'
for kubeconfigFile in `find "${ADD_KUBECONFIG_FILES}" -type f -name "*.yml" -o -name "*.yaml"`
do
    echo "$kubeconfigFile added"
    export KUBECONFIG="$kubeconfigFile:$KUBECONFIG"
done
IFS="$OIFS"
