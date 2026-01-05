require 'spec_helper'

describe 'wordpress::php' do
  context 'When all attributes are default, on Ubuntu 20.04' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'ubuntu', version: '20.04')
      runner.converge(described_recipe)
    end

    # Test Case 3: Verify PHP core package installation
    it 'installs the php package' do
      expect(chef_run).to install_package('php')
    end

    it 'installs the libapache2-mod-php package' do
      expect(chef_run).to install_package('libapache2-mod-php')
    end

    # Test Case 3 continued: Verify PHP MySQL extension
    it 'installs php-mysql extension' do
      expect(chef_run).to install_package('php-mysql')
    end

    it 'installs php-gd extension' do
      expect(chef_run).to install_package('php-gd')
    end

    it 'installs php-xml extension' do
      expect(chef_run).to install_package('php-xml')
    end

    it 'installs php-mbstring extension' do
      expect(chef_run).to install_package('php-mbstring')
    end

    it 'installs php-curl extension' do
      expect(chef_run).to install_package('php-curl')
    end

    it 'installs php-zip extension' do
      expect(chef_run).to install_package('php-zip')
    end
  end

  context 'When all attributes are default, on CentOS 7' do
    let(:chef_run) do
      runner = ChefSpec::SoloRunner.new(platform: 'centos', version: '7')
      runner.converge(described_recipe)
    end

    # Test Case 3 (CentOS): Verify PHP installation on CentOS
    it 'installs the php package on CentOS' do
      expect(chef_run).to install_package('php')
    end

    it 'installs php-mysql extension on CentOS' do
      expect(chef_run).to install_package('php-mysql')
    end

    it 'installs php-gd extension on CentOS' do
      expect(chef_run).to install_package('php-gd')
    end
  end
end
