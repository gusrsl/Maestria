# WordPress Integration Tests
# ===========================
# Using InSpec for Test Kitchen integration tests
# These tests verify the complete WordPress installation

# Test Case 1: Verify Apache/httpd service is running and enabled
describe service('apache2') do
  it { should be_installed }
  it { should be_enabled }
  it { should be_running }
  only_if { os.debian? }
end

describe service('httpd') do
  it { should be_installed }
  it { should be_enabled }
  it { should be_running }
  only_if { os.redhat? }
end

# Test Case 2: Verify port 80 is listening
describe port(80) do
  it { should be_listening }
  its('protocols') { should include 'tcp' }
end

# Test Case 3: Verify MariaDB service is running
describe service('mariadb') do
  it { should be_enabled }
  it { should be_running }
end

# Test Case 4: Verify WordPress files exist
describe file('/var/www/html/wordpress') do
  it { should be_directory }
  it { should be_owned_by 'www-data' }
  only_if { os.debian? }
end

describe file('/var/www/html/wordpress') do
  it { should be_directory }
  it { should be_owned_by 'apache' }
  only_if { os.redhat? }
end

describe file('/var/www/html/wordpress/wp-config.php') do
  it { should exist }
  it { should be_file }
  its('mode') { should cmp '0640' }
end

describe file('/var/www/html/wordpress/wp-includes') do
  it { should be_directory }
end

describe file('/var/www/html/wordpress/wp-admin') do
  it { should be_directory }
end

describe file('/var/www/html/wordpress/wp-content') do
  it { should be_directory }
end

# Test Case 5: Verify WordPress responds via HTTP
describe http('http://localhost', enable_remote_worker: true) do
  its('status') { should eq 200 }
  its('body') { should match(/WordPress|wp-content|blog/) }
end

# Additional verification: Database exists
describe command('mysql -e "SHOW DATABASES LIKE \'wordpress\'"') do
  its('stdout') { should match(/wordpress/) }
  its('exit_status') { should eq 0 }
end

# Verify WordPress user exists in database
describe command("mysql -e \"SELECT User FROM mysql.user WHERE User='wp_user'\"") do
  its('stdout') { should match(/wp_user/) }
  its('exit_status') { should eq 0 }
end

# Verify WP-CLI is installed
describe file('/usr/local/bin/wp') do
  it { should exist }
  it { should be_executable }
end

# Verify WordPress is properly installed using WP-CLI
describe command('/usr/local/bin/wp core is-installed --path=/var/www/html/wordpress --allow-root') do
  its('exit_status') { should eq 0 }
end

# Verify PHP is installed and working
describe command('php -v') do
  its('exit_status') { should eq 0 }
  its('stdout') { should match(/PHP/) }
end

# Verify required PHP extensions
describe command('php -m') do
  its('stdout') { should match(/mysql/) }
  its('stdout') { should match(/gd|GD/) }
  its('stdout') { should match(/xml|XML/) }
  its('stdout') { should match(/mbstring/) }
  its('stdout') { should match(/curl/) }
end
