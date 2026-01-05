#
# Cookbook:: wordpress
# Recipe:: default
#
# Copyright:: 2024, TechOps Solutions
#
# Licensed under the Apache License, Version 2.0
#

# Main recipe that orchestrates the complete WordPress installation
# This recipe includes all component recipes in the correct order

# 1. Install and configure Apache web server
include_recipe 'wordpress::apache'

# 2. Install PHP and required extensions
include_recipe 'wordpress::php'

# 3. Install and configure MySQL/MariaDB
include_recipe 'wordpress::mysql'

# 4. Download, install and configure WordPress
include_recipe 'wordpress::wordpress'

log 'wordpress_installation_complete' do
  message 'WordPress installation completed successfully!'
  level :info
end
