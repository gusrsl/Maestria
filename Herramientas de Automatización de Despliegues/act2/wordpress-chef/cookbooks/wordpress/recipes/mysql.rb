#
# Cookbook:: wordpress
# Recipe:: mysql
#
# Copyright:: 2024, TechOps Solutions
#
# Installs and configures MySQL/MariaDB for WordPress
#

# Determine MySQL packages based on platform
mysql_packages = case node['platform_family']
                 when 'rhel', 'fedora', 'amazon'
                   %w[mariadb-server mariadb]
                 else
                   %w[mariadb-server mariadb-client]
                 end

mysql_service = case node['platform_family']
                when 'rhel', 'fedora', 'amazon'
                  'mariadb'
                else
                  'mariadb'
                end

# Install MySQL/MariaDB packages
mysql_packages.each do |pkg|
  package pkg do
    action :install
  end
end

# Enable and start MySQL service
service mysql_service do
  action [:enable, :start]
end

# Wait for MySQL to be ready
execute 'wait_for_mysql' do
  command 'sleep 5'
  action :run
end

# Create WordPress database
execute 'create_wordpress_database' do
  command "mysql -e \"CREATE DATABASE IF NOT EXISTS #{node['wordpress']['db']['name']} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\""
  not_if "mysql -e \"SHOW DATABASES LIKE '#{node['wordpress']['db']['name']}'\" | grep -q #{node['wordpress']['db']['name']}"
end

# Create WordPress database user
execute 'create_wordpress_user' do
  command <<-SQL
    mysql -e "CREATE USER IF NOT EXISTS '#{node['wordpress']['db']['user']}'@'#{node['wordpress']['db']['host']}' IDENTIFIED BY '#{node['wordpress']['db']['password']}';"
  SQL
  not_if "mysql -e \"SELECT User FROM mysql.user WHERE User='#{node['wordpress']['db']['user']}'\" | grep -q #{node['wordpress']['db']['user']}"
end

# Grant privileges to WordPress user
execute 'grant_wordpress_privileges' do
  command <<-SQL
    mysql -e "GRANT ALL PRIVILEGES ON #{node['wordpress']['db']['name']}.* TO '#{node['wordpress']['db']['user']}'@'#{node['wordpress']['db']['host']}';"
  SQL
end

# Flush privileges
execute 'flush_privileges' do
  command 'mysql -e "FLUSH PRIVILEGES;"'
end

log 'mysql_installation_complete' do
  message 'MySQL/MariaDB installed and configured successfully!'
  level :info
end
