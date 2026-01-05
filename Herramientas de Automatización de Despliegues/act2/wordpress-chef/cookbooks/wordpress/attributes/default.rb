# WordPress Cookbook Attributes
# ============================

# MySQL/MariaDB Configuration
default['wordpress']['db']['name'] = 'wordpress'
default['wordpress']['db']['user'] = 'wp_user'
default['wordpress']['db']['password'] = 'wp_secure_password_2024'
default['wordpress']['db']['host'] = 'localhost'
default['wordpress']['db']['root_password'] = 'root_secure_password_2024'

# WordPress Configuration
default['wordpress']['version'] = 'latest'
default['wordpress']['url'] = 'https://wordpress.org/latest.tar.gz'
default['wordpress']['dir'] = '/var/www/html/wordpress'
default['wordpress']['site_title'] = 'Mi Blog WordPress'
default['wordpress']['admin_user'] = 'admin'
default['wordpress']['admin_password'] = 'admin_password_2024'
default['wordpress']['admin_email'] = 'admin@example.com'

# Apache Configuration
default['wordpress']['server_name'] = 'localhost'
default['wordpress']['server_port'] = 80

# Table prefix for security
default['wordpress']['table_prefix'] = 'wp_'

# Debug mode (disable in production)
default['wordpress']['debug'] = false
