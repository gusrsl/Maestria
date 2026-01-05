#
# Cookbook:: wordpress
# Recipe:: apache
#
# Copyright:: 2024, TechOps Solutions
#
# Installs and configures Apache web server for WordPress
#

# Determine package names based on platform
apache_service = case node['platform_family']
                 when 'rhel', 'fedora', 'amazon'
                   'httpd'
                 else
                   'apache2'
                 end

apache_package = case node['platform_family']
                 when 'rhel', 'fedora', 'amazon'
                   'httpd'
                 else
                   'apache2'
                 end

# Install Apache
package apache_package do
  action :install
end

# Enable and start Apache service
service apache_service do
  action [:enable, :start]
end

# Create WordPress virtual host configuration
template '/etc/apache2/sites-available/wordpress.conf' do
  source 'wordpress.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    server_name: node['wordpress']['server_name'],
    document_root: node['wordpress']['dir'],
    server_port: node['wordpress']['server_port']
  )
  notifies :restart, "service[#{apache_service}]", :delayed
  only_if { node['platform_family'] == 'debian' }
end

# For RHEL/CentOS
template '/etc/httpd/conf.d/wordpress.conf' do
  source 'wordpress.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    server_name: node['wordpress']['server_name'],
    document_root: node['wordpress']['dir'],
    server_port: node['wordpress']['server_port']
  )
  notifies :restart, "service[#{apache_service}]", :delayed
  only_if { node['platform_family'] == 'rhel' }
end

# Enable required Apache modules (Debian/Ubuntu)
if node['platform_family'] == 'debian'
  execute 'enable_rewrite_module' do
    command 'a2enmod rewrite'
    not_if 'apache2ctl -M | grep rewrite'
    notifies :restart, "service[#{apache_service}]", :delayed
  end

  execute 'enable_wordpress_site' do
    command 'a2ensite wordpress.conf'
    not_if { ::File.symlink?('/etc/apache2/sites-enabled/wordpress.conf') }
    notifies :restart, "service[#{apache_service}]", :delayed
  end

  execute 'disable_default_site' do
    command 'a2dissite 000-default.conf'
    only_if { ::File.symlink?('/etc/apache2/sites-enabled/000-default.conf') }
    notifies :restart, "service[#{apache_service}]", :delayed
  end
end

log 'apache_installation_complete' do
  message 'Apache web server installed and configured successfully!'
  level :info
end
