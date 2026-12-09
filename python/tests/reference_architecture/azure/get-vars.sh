#!/bin/bash

export CURRENT_CONTROLLER=$(yq -r '.current-controller' ~/.local/share/juju/controllers.yaml)

export TF_VAR_JUJU_CONTROLLER_IPS=$(yq -r '.controllers[strenv(CURRENT_CONTROLLER)].api-endpoints | join(",")' ~/.local/share/juju/controllers.yaml)
export TF_VAR_JUJU_USERNAME=$(yq -r '.controllers[strenv(CURRENT_CONTROLLER)].user' ~/.local/share/juju/accounts.yaml)
export TF_VAR_JUJU_PASSWORD=$(yq -r '.controllers[strenv(CURRENT_CONTROLLER)].password' ~/.local/share/juju/accounts.yaml)
export TF_VAR_JUJU_CA_CERTIFICATE=$(yq -r '.controllers[strenv(CURRENT_CONTROLLER)].ca-cert' ~/.local/share/juju/controllers.yaml | base64 -w0)
export TF_VAR_K8S_CLOUD=$(yq -r '.controllers[strenv(CURRENT_CONTROLLER)].cloud' ~/.local/share/juju/controllers.yaml)
export TF_VAR_K8S_CREDENTIAL="$TF_VAR_K8S_CLOUD"
