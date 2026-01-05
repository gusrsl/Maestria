$document_root = '/vagrant'

include '::mysql::server'

mysql::db { 'wordpressdb':
  user     => 'myuser',
  password => 'mypass',
  host     => 'localhost',
  grant    => ['SELECT', 'UPDATE','INSERT', 'DELETE', 'CREATE', 'DROP','ALTER'],
}

exec { 'curl -O https://wordpress.org/latest.tar.gz':
   command => 'curl -O https://wordpress.org/latest.tar.gz',
   path => "/bin:/sbin:/usr/bin:/usr/sbin",
}

exec { 'tar xzvf latest.tar.gz':
   command => 'tar xzvf latest.tar.gz',
   path => "/bin:/sbin:/usr/bin:/usr/sbin",
}

include apache

file { '/srv/www':
    ensure => 'directory',
}

# Los directorios se crean individualmente
file { '/srv/www/wordpress':
    ensure => 'directory',
}

exec { 'cp wordpress':
   command => 'cp -r /home/vagrant/wordpress/* /srv/www/wordpress',
   path => "/bin:/sbin:/usr/bin:/usr/sbin",
}


file { '/srv/www/wordpress/wp-config.php':
    source => 'puppet:///modules/apache/wp-config.php',
    ensure => present,
    notify  => Service['apache2'],
    require => Mysql::Db[wordpressdb],
}



# Instalar WordPress desde WP-CLI
# ./wp-cli.phar core install --url=http://localhost:8080 --title="Blog personal" --admin_user=adminuser --admin_password=adminpassword --admin_email=admin@example.com --skip-email --path=/srv/www/wordpress/
exec { 'wp-install':
  command => 'wp core install --url=http://localhost:8080 --title="Blog personal" --admin_user=adminuser --admin_password=adminpassword --admin_email=admin@example.com --skip-email --path=/srv/www/wordpress/',
  path    => ['/usr/local/bin', '/usr/bin', '/bin'],
  cwd     => '/srv/www/wordpress',
  user => 'www-data',
  returns => [0, 1],
  require => File['/srv/www/wordpress/wp-config.php'],
}

# Crear post automatizado
#./wp-cli.phar post create --post_title="This is my FinTech Solution" --post_content="Greetings" --post_status=publish --path=/srv/www/wordpress
exec { 'create-post':
  command => 'wp post create --post_title="This is my FinTech Solution" --post_content="Greetings"  --post_status=publish #--path=/srv/www/wordpress',
  user => 'www-data',
  cwd     => '/srv/www/wordpress',
  path    => ['/usr/local/bin', '/usr/bin', '/bin'],
  returns => [0, 1],
  require => Exec['wp-install']
}

# Este recurso después de hacer el backup
#file { '/home/vagrant/backup.sql':
#    source => 'puppet:///modules/apache/backup.sql',
#    ensure => present,
#}
# Este recurso después de hacer el backup. IMPORTANTE: el backup tiene que ser compatible con la version de Wordpress usada al generarlo!

#exec { 'mysql restore':
#   command => 'mysql -u root wordpressdb < /home/vagrant/backup.sql',
#   path => "/bin:/sbin:/usr/bin:/usr/sbin",
#   require => Mysql::Db[wordpressdb],
#}

#exec { 'a2ensite wordpress':
#  command => 'a2ensite wordpress',
 # path => "/bin:/sbin:/usr/bin:/usr/sbin",
  #require => Exec['create-post'],
#}


#exec { 'End Message':
#  command => "echo 'Fin del main.pp'",
  # unless => "test -f ${document_root}/index.html",
#  path => "/bin:/sbin:/usr/bin:/usr/sbin",
#}

notify { 'http://localhost:8080/':
  message => "Please visit http://localhost:8080/",
  require => Exec['create-post'],
}

