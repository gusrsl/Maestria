require 'spec_helper'

describe 'wordpress::default' do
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
        node.normal['wordpress']['server_port'] = 80
      end
      # Stub commands
      stub_command('apache2ctl -M | grep rewrite').and_return(false)
      stub_command("mysql -e \"SHOW DATABASES LIKE 'wordpress'\" | grep -q wordpress").and_return(false)
      stub_command("mysql -e \"SELECT User FROM mysql.user WHERE User='wp_user'\" | grep -q wp_user").and_return(false)
      stub_command("/usr/local/bin/wp core is-installed --path='/var/www/html/wordpress' --allow-root").and_return(false)
      stub_command("/usr/local/bin/wp post list --path='/var/www/html/wordpress' --allow-root | grep -q 'Bienvenido'").and_return(false)
      runner.converge(described_recipe)
    end

    it 'converges successfully' do
      expect { chef_run }.to_not raise_error
    end

    it 'includes the apache recipe' do
      expect(chef_run).to include_recipe('wordpress::apache')
    end

    it 'includes the php recipe' do
      expect(chef_run).to include_recipe('wordpress::php')
    end

    it 'includes the mysql recipe' do
      expect(chef_run).to include_recipe('wordpress::mysql')
    end

    it 'includes the wordpress recipe' do
      expect(chef_run).to include_recipe('wordpress::wordpress')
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
        node.normal['wordpress']['server_port'] = 80
      end
      # Stub commands
      stub_command("mysql -e \"SHOW DATABASES LIKE 'wordpress'\" | grep -q wordpress").and_return(false)
      stub_command("mysql -e \"SELECT User FROM mysql.user WHERE User='wp_user'\" | grep -q wp_user").and_return(false)
      stub_command("/usr/local/bin/wp core is-installed --path='/var/www/html/wordpress' --allow-root").and_return(false)
      stub_command("/usr/local/bin/wp post list --path='/var/www/html/wordpress' --allow-root | grep -q 'Bienvenido'").and_return(false)
      runner.converge(described_recipe)
    end

    it 'converges successfully' do
      expect { chef_run }.to_not raise_error
    end
  end
end
