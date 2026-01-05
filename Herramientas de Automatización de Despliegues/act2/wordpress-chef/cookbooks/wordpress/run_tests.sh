#!/bin/bash
export CHEF_LICENSE=accept-silent
cd "$(dirname "$0")"
/opt/chef-workstation/bin/chef exec rspec spec/ --format documentation
