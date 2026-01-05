require 'spec_helper'

describe 'wordpress::apache' do
  context 'When all attributes are default, on Ubuntu 20.04' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'ubuntu', version: '20.04') do |node|
        node.normal['wordpress']['dir'] = '/var/www/html/wordpress'
        node.normal['wordpress']['server_name'] = 'localhost'
        node.normal['wordpress']['server_port'] = 80
      end
      # Stub commands for Apache
      stub_command('apache2ctl -M | grep rewrite').and_return(false)
      runner.converge(described_recipe)
    end

    # Test Case 1: Verify Apache package installation (Ubuntu)
    it 'installs the apache2 package on Ubuntu' do
      expect(chef_run).to install_package('apache2')
    end

    # Test Case 2: Verify Apache service is enabled and started
    it 'enables and starts the apache2 service' do
      expect(chef_run).to enable_service('apache2')
      expect(chef_run).to start_service('apache2')
    end

    it 'creates the WordPress virtual host configuration' do
      expect(chef_run).to create_template('/etc/apache2/sites-available/wordpress.conf')
    end
  end

  context 'When all attributes are default, on CentOS 7' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'centos', version: '7') do |node|
        node.normal['wordpress']['dir'] = '/var/www/html/wordpress'
        node.normal['wordpress']['server_name'] = 'localhost'
        node.normal['wordpress']['server_port'] = 80
      end
      runner.converge(described_recipe)
    end

    # Test Case 1 (CentOS): Verify httpd package installation
    it 'installs the httpd package on CentOS' do
      expect(chef_run).to install_package('httpd')
    end

    # Test Case 2 (CentOS): Verify httpd service is enabled and started
    it 'enables and starts the httpd service' do
      expect(chef_run).to enable_service('httpd')
      expect(chef_run).to start_service('httpd')
    end

    it 'creates the WordPress virtual host configuration for CentOS' do
      expect(chef_run).to create_template('/etc/httpd/conf.d/wordpress.conf')
    end
  end
end
