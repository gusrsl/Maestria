require 'spec_helper'

describe 'wordpress::wordpress' do
  context 'When all attributes are default, on Ubuntu 20.04' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'ubuntu', version: '20.04') do |node|
        node.normal['wordpress']['dir'] = '/var/www/html/wordpress'
        node.normal['wordpress']['url'] = 'https://wordpress.org/latest.tar.gz'
        node.normal['wordpress']['server_name'] = 'localhost'
        node.normal['wordpress']['site_title'] = 'Mi Blog WordPress'
        node.normal['wordpress']['admin_user'] = 'admin'
        node.normal['wordpress']['admin_password'] = 'admin_password_2024'
        node.normal['wordpress']['admin_email'] = 'admin@example.com'
        node.normal['wordpress']['db']['name'] = 'wordpress'
        node.normal['wordpress']['db']['user'] = 'wp_user'
        node.normal['wordpress']['db']['password'] = 'wp_secure_password_2024'
        node.normal['wordpress']['db']['host'] = 'localhost'
        node.normal['wordpress']['table_prefix'] = 'wp_'
        node.normal['wordpress']['debug'] = false
      end
      # Stub commands for WordPress
      stub_command("/usr/local/bin/wp core is-installed --path='/var/www/html/wordpress' --allow-root").and_return(false)
      stub_command("/usr/local/bin/wp post list --path='/var/www/html/wordpress' --allow-root | grep -q 'Bienvenido'").and_return(false)
      runner.converge(described_recipe)
    end

    # Test Case 5: Verify WordPress directory creation
    it 'creates the WordPress directory' do
      expect(chef_run).to create_directory('/var/www/html/wordpress').with(
        owner: 'www-data',
        group: 'www-data',
        mode: '0755'
      )
    end

    it 'installs wget package' do
      expect(chef_run).to install_package('wget')
    end

    it 'installs tar package' do
      expect(chef_run).to install_package('tar')
    end

    # Test Case 5 continued: Verify WordPress download
    it 'downloads WordPress archive' do
      expect(chef_run).to create_remote_file('/tmp/wordpress.tar.gz').with(
        source: 'https://wordpress.org/latest.tar.gz'
      )
    end

    it 'extracts WordPress archive' do
      expect(chef_run).to run_execute('extract_wordpress')
    end

    it 'creates wp-config.php from template' do
      expect(chef_run).to create_template('/var/www/html/wordpress/wp-config.php').with(
        owner: 'www-data',
        group: 'www-data',
        mode: '0640'
      )
    end

    it 'downloads WP-CLI' do
      expect(chef_run).to create_remote_file('/usr/local/bin/wp').with(
        mode: '0755'
      )
    end

    it 'sets correct ownership for WordPress files' do
      expect(chef_run).to run_execute('set_wordpress_ownership')
    end

    it 'sets correct directory permissions' do
      expect(chef_run).to run_execute('set_wordpress_dir_permissions')
    end

    it 'sets correct file permissions' do
      expect(chef_run).to run_execute('set_wordpress_file_permissions')
    end
  end

  context 'When all attributes are default, on CentOS 7' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'centos', version: '7') do |node|
        node.normal['wordpress']['dir'] = '/var/www/html/wordpress'
        node.normal['wordpress']['url'] = 'https://wordpress.org/latest.tar.gz'
        node.normal['wordpress']['server_name'] = 'localhost'
        node.normal['wordpress']['site_title'] = 'Mi Blog WordPress'
        node.normal['wordpress']['admin_user'] = 'admin'
        node.normal['wordpress']['admin_password'] = 'admin_password_2024'
        node.normal['wordpress']['admin_email'] = 'admin@example.com'
        node.normal['wordpress']['db']['name'] = 'wordpress'
        node.normal['wordpress']['db']['user'] = 'wp_user'
        node.normal['wordpress']['db']['password'] = 'wp_secure_password_2024'
        node.normal['wordpress']['db']['host'] = 'localhost'
        node.normal['wordpress']['table_prefix'] = 'wp_'
        node.normal['wordpress']['debug'] = false
      end
      # Stub commands for WordPress
      stub_command("/usr/local/bin/wp core is-installed --path='/var/www/html/wordpress' --allow-root").and_return(false)
      stub_command("/usr/local/bin/wp post list --path='/var/www/html/wordpress' --allow-root | grep -q 'Bienvenido'").and_return(false)
      runner.converge(described_recipe)
    end

    # Test Case 5 (CentOS): Verify WordPress directory with correct owner
    it 'creates the WordPress directory with apache owner on CentOS' do
      expect(chef_run).to create_directory('/var/www/html/wordpress').with(
        owner: 'apache',
        group: 'apache'
      )
    end
  end
end
