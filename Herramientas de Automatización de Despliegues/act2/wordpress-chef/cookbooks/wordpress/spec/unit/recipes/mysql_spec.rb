require 'spec_helper'

describe 'wordpress::mysql' do
  context 'When all attributes are default, on Ubuntu 20.04' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'ubuntu', version: '20.04') do |node|
        node.normal['wordpress']['db']['name'] = 'wordpress'
        node.normal['wordpress']['db']['user'] = 'wp_user'
        node.normal['wordpress']['db']['password'] = 'wp_secure_password_2024'
        node.normal['wordpress']['db']['host'] = 'localhost'
      end
      # Stub MySQL commands
      stub_command("mysql -e \"SHOW DATABASES LIKE 'wordpress'\" | grep -q wordpress").and_return(false)
      stub_command("mysql -e \"SELECT User FROM mysql.user WHERE User='wp_user'\" | grep -q wp_user").and_return(false)
      runner.converge(described_recipe)
    end

    # Test Case 4: Verify MariaDB server installation
    it 'installs the mariadb-server package' do
      expect(chef_run).to install_package('mariadb-server')
    end

    it 'installs the mariadb-client package' do
      expect(chef_run).to install_package('mariadb-client')
    end

    it 'enables and starts the mariadb service' do
      expect(chef_run).to enable_service('mariadb')
      expect(chef_run).to start_service('mariadb')
    end

    # Test Case 4 continued: Verify WordPress database creation
    it 'creates the WordPress database' do
      expect(chef_run).to run_execute('create_wordpress_database')
    end

    it 'creates the WordPress database user' do
      expect(chef_run).to run_execute('create_wordpress_user')
    end

    it 'grants privileges to WordPress user' do
      expect(chef_run).to run_execute('grant_wordpress_privileges')
    end

    it 'flushes MySQL privileges' do
      expect(chef_run).to run_execute('flush_privileges')
    end
  end

  context 'When all attributes are default, on CentOS 7' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'centos', version: '7') do |node|
        node.normal['wordpress']['db']['name'] = 'wordpress'
        node.normal['wordpress']['db']['user'] = 'wp_user'
        node.normal['wordpress']['db']['password'] = 'wp_secure_password_2024'
        node.normal['wordpress']['db']['host'] = 'localhost'
      end
      # Stub MySQL commands
      stub_command("mysql -e \"SHOW DATABASES LIKE 'wordpress'\" | grep -q wordpress").and_return(false)
      stub_command("mysql -e \"SELECT User FROM mysql.user WHERE User='wp_user'\" | grep -q wp_user").and_return(false)
      runner.converge(described_recipe)
    end

    # Test Case 4 (CentOS): Verify MariaDB installation on CentOS
    it 'installs the mariadb-server package on CentOS' do
      expect(chef_run).to install_package('mariadb-server')
    end

    it 'installs the mariadb package on CentOS' do
      expect(chef_run).to install_package('mariadb')
    end
  end
end
