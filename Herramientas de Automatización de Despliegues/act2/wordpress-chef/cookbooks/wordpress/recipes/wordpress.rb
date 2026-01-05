#
# Cookbook:: wordpress
# Recipe:: wordpress
#
# Copyright:: 2024, TechOps Solutions
#
# Downloads, installs and configures WordPress
#

# Determine web user based on platform
web_user = case node['platform_family']
           when 'rhel', 'fedora', 'amazon'
             'apache'
           else
             'www-data'
           end

web_group = web_user

# Create WordPress directory
directory node['wordpress']['dir'] do
  owner web_user
  group web_group
  mode '0755'
  recursive true
  action :create
end

# Install required packages for downloading and extracting
package 'wget' do
  action :install
end

package 'tar' do
  action :install
end

# Download WordPress
remote_file '/tmp/wordpress.tar.gz' do
  source node['wordpress']['url']
  owner 'root'
  group 'root'
  mode '0644'
  action :create
  not_if { ::File.exist?("#{node['wordpress']['dir']}/wp-config.php") }
end

# Extract WordPress
execute 'extract_wordpress' do
  command "tar -xzf /tmp/wordpress.tar.gz -C #{::File.dirname(node['wordpress']['dir'])} && mv #{::File.dirname(node['wordpress']['dir'])}/wordpress/* #{node['wordpress']['dir']}/ 2>/dev/null || true"
  not_if { ::File.exist?("#{node['wordpress']['dir']}/wp-includes") }
end

# Remove temporary extraction directory
directory "#{::File.dirname(node['wordpress']['dir'])}/wordpress" do
  action :delete
  recursive true
  only_if { ::Dir.exist?("#{::File.dirname(node['wordpress']['dir'])}/wordpress") }
end

# Generate WordPress security keys
ruby_block 'generate_wp_keys' do
  block do
    require 'securerandom'
    node.run_state['wp_auth_key'] = SecureRandom.hex(32)
    node.run_state['wp_secure_auth_key'] = SecureRandom.hex(32)
    node.run_state['wp_logged_in_key'] = SecureRandom.hex(32)
    node.run_state['wp_nonce_key'] = SecureRandom.hex(32)
    node.run_state['wp_auth_salt'] = SecureRandom.hex(32)
    node.run_state['wp_secure_auth_salt'] = SecureRandom.hex(32)
    node.run_state['wp_logged_in_salt'] = SecureRandom.hex(32)
    node.run_state['wp_nonce_salt'] = SecureRandom.hex(32)
  end
  action :run
end

# Create wp-config.php from template
template "#{node['wordpress']['dir']}/wp-config.php" do
  source 'wp-config.php.erb'
  owner web_user
  group web_group
  mode '0640'
  variables lazy {
    {
      db_name: node['wordpress']['db']['name'],
      db_user: node['wordpress']['db']['user'],
      db_password: node['wordpress']['db']['password'],
      db_host: node['wordpress']['db']['host'],
      table_prefix: node['wordpress']['table_prefix'],
      debug: node['wordpress']['debug'],
      auth_key: node.run_state['wp_auth_key'],
      secure_auth_key: node.run_state['wp_secure_auth_key'],
      logged_in_key: node.run_state['wp_logged_in_key'],
      nonce_key: node.run_state['wp_nonce_key'],
      auth_salt: node.run_state['wp_auth_salt'],
      secure_auth_salt: node.run_state['wp_secure_auth_salt'],
      logged_in_salt: node.run_state['wp_logged_in_salt'],
      nonce_salt: node.run_state['wp_nonce_salt']
    }
  }
end

# Set correct ownership for WordPress files
execute 'set_wordpress_ownership' do
  command "chown -R #{web_user}:#{web_group} #{node['wordpress']['dir']}"
end

# Set correct permissions for WordPress directories
execute 'set_wordpress_dir_permissions' do
  command "find #{node['wordpress']['dir']} -type d -exec chmod 755 {} \\;"
end

# Set correct permissions for WordPress files
execute 'set_wordpress_file_permissions' do
  command "find #{node['wordpress']['dir']} -type f -exec chmod 644 {} \\;"
end

# Install WP-CLI for automated WordPress setup
remote_file '/usr/local/bin/wp' do
  source 'https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar'
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Run WordPress installation using WP-CLI
execute 'install_wordpress' do
  command <<-CMD
    /usr/local/bin/wp core install \
      --url='http://#{node['wordpress']['server_name']}' \
      --title='#{node['wordpress']['site_title']}' \
      --admin_user='#{node['wordpress']['admin_user']}' \
      --admin_password='#{node['wordpress']['admin_password']}' \
      --admin_email='#{node['wordpress']['admin_email']}' \
      --path='#{node['wordpress']['dir']}' \
      --allow-root
  CMD
  not_if "/usr/local/bin/wp core is-installed --path='#{node['wordpress']['dir']}' --allow-root"
end

# Create a sample post
execute 'create_sample_post' do
  command <<-CMD
    /usr/local/bin/wp post create \
      --post_title='Bienvenido a mi Blog' \
      --post_content='Este es mi primer post creado automáticamente con Chef. ¡La automatización funciona!' \
      --post_status='publish' \
      --path='#{node['wordpress']['dir']}' \
      --allow-root
  CMD
  only_if "/usr/local/bin/wp core is-installed --path='#{node['wordpress']['dir']}' --allow-root"
  not_if "/usr/local/bin/wp post list --path='#{node['wordpress']['dir']}' --allow-root | grep -q 'Bienvenido'"
end

log 'wordpress_installation_complete' do
  message 'WordPress installed and configured successfully! Access it at http://localhost'
  level :info
end
