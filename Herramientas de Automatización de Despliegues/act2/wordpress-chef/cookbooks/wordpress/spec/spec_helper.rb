require 'chefspec'
require 'chefspec/berkshelf'

# Configure ChefSpec
RSpec.configure do |config|
  config.color = true
  config.formatter = :documentation
  config.log_level = :error
end

# Default ChefSpec configuration
ChefSpec::Coverage.start!

# Helper method to create a runner
def chef_run_ubuntu
  ChefSpec::SoloRunner.new(platform: 'ubuntu', version: '20.04')
end

def chef_run_centos
  ChefSpec::SoloRunner.new(platform: 'centos', version: '7')
end
