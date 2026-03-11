#!/bin/bash
set -e
set -u

############################
# ADD YOUR OWN REQUIREMENT #
############################
apt update
apt install -y libssl-dev libcurl4-openssl-dev

/bin/bash