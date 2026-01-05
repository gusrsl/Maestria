#
# Cookbook:: wordpress
# Recipe:: php
#
# Copyright:: 2024, TechOps Solutions
#
# Installs PHP and required extensions for WordPress
#

# Determine PHP packages based on platform
php_packages = case node['platform_family']
               when 'rhel', 'fedora', 'amazon'
                 if node['platform_version'].to_i >= 8
                   # CentOS/RHEL 8+
                   %w[php php-mysqlnd php-gd php-xml php-mbstring php-json php-curl php-zip]
                 else
                   # CentOS/RHEL 7
                   %w[php php-mysql php-gd php-xml php-mbstring php-json php-curl php-zip]
                 end
               else
                 # Debian/Ubuntu
                 %w[php libapache2-mod-php php-mysql php-gd php-xml php-mbstring php-json php-curl php-zip]
               end

# Install PHP packages
php_packages.each do |pkg|
  package pkg do
    action :install
  end
end

# Determine Apache service name for notification
apache_service = case node['platform_family']
                 when 'rhel', 'fedora', 'amazon'
                   'httpd'
                 else
                   'apache2'
                 end

# Create PHP configuration for WordPress
directory '/etc/php.d' do
  recursive true
  only_if { node['platform_family'] == 'rhel' }
end

# Restart Apache to load PHP module
service apache_service do
  action :nothing
end

log 'php_installation_complete' do
  message 'PHP and required extensions installed successfully!'
  level :info
end
