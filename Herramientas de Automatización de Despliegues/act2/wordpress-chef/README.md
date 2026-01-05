# WordPress Chef Cookbook

## Descripción

Este proyecto automatiza la instalación completa de WordPress utilizando **Chef** como herramienta de gestión de configuraciones. Incluye la instalación de todos los componentes necesarios:

- **Apache** - Servidor web
- **PHP** - Lenguaje de programación
- **MySQL/MariaDB** - Base de datos
- **WordPress** - Sistema de gestión de contenidos

## Requisitos

### Software necesario

- **Vagrant** >= 2.2.0
- **VirtualBox** >= 6.0 (o VMware)
- **Chef Workstation** >= 21.0 (para pruebas)

### Instalación en macOS

```bash
# Instalar Vagrant
brew install --cask vagrant

# Instalar VirtualBox
brew install --cask virtualbox

# Instalar Chef Workstation
brew install --cask chef-workstation
```

## Estructura del Proyecto

```
wordpress-chef/
├── Vagrantfile                    # Configuración de Vagrant
├── README.md                      # Este archivo
└── cookbooks/
    └── wordpress/
        ├── metadata.rb            # Metadatos del cookbook
        ├── Berksfile              # Gestión de dependencias
        ├── chefignore             # Archivos ignorados
        ├── kitchen.yml            # Configuración Test Kitchen
        ├── attributes/
        │   └── default.rb         # Atributos por defecto
        ├── recipes/
        │   ├── default.rb         # Receta principal
        │   ├── apache.rb          # Instalación Apache
        │   ├── php.rb             # Instalación PHP
        │   ├── mysql.rb           # Instalación MySQL
        │   └── wordpress.rb       # Instalación WordPress
        ├── templates/
        │   ├── wp-config.php.erb  # Template configuración WP
        │   └── wordpress.conf.erb # Template VirtualHost
        ├── spec/                  # Pruebas unitarias (ChefSpec)
        │   ├── spec_helper.rb
        │   └── unit/recipes/
        │       ├── default_spec.rb
        │       ├── apache_spec.rb
        │       ├── php_spec.rb
        │       ├── mysql_spec.rb
        │       └── wordpress_spec.rb
        └── test/                  # Pruebas de integración
            └── integration/
                └── default/
                    └── default_test.rb
```

## Uso

### Levantar la máquina virtual

```bash
cd wordpress-chef
vagrant up
```

### Acceder a WordPress

Una vez finalizado el aprovisionamiento:

- **Sitio web**: http://192.168.56.10 o http://localhost:8080
- **Admin**: http://192.168.56.10/wp-admin
  - Usuario: `admin`
  - Contraseña: `admin_password_2024`

### Comandos útiles de Vagrant

```bash
# Ver estado de la VM
vagrant status

# Conectar por SSH
vagrant ssh

# Reaprovisionar
vagrant provision

# Detener la VM
vagrant halt

# Destruir la VM
vagrant destroy
```

## Pruebas

### Pruebas Unitarias (ChefSpec)

Las pruebas unitarias verifican que las recetas Chef producen los recursos esperados sin ejecutar realmente la configuración.

```bash
cd cookbooks/wordpress

# Ejecutar todas las pruebas unitarias
chef exec rspec spec/

# Ejecutar pruebas de una receta específica
chef exec rspec spec/unit/recipes/apache_spec.rb
```

**Casos de prueba unitaria implementados:**

1. Instalación del paquete Apache correcto según plataforma
2. Servicio Apache habilitado y corriendo
3. Instalación de PHP y extensiones requeridas
4. Creación de base de datos WordPress
5. Descarga y extracción de WordPress

### Pruebas de Integración (Test Kitchen + InSpec)

Las pruebas de integración verifican que la configuración funciona correctamente en sistemas reales.

```bash
cd cookbooks/wordpress

# Listar instancias disponibles
kitchen list

# Ejecutar pruebas en Ubuntu
kitchen test ubuntu-2004

# Ejecutar pruebas en CentOS
kitchen test centos-7

# Ejecutar todas las pruebas
kitchen test

# Crear instancia sin destruir (para debugging)
kitchen converge ubuntu-2004

# Ejecutar solo las pruebas
kitchen verify ubuntu-2004

# Destruir instancia
kitchen destroy ubuntu-2004
```

**Casos de prueba de integración implementados:**

1. Puerto 80 escuchando (Apache activo)
2. Servicio Apache/httpd habilitado y corriendo
3. Servicio MariaDB corriendo
4. Archivos de WordPress existentes con permisos correctos
5. WordPress accesible vía HTTP (respuesta 200)

## Plataformas Soportadas

- Ubuntu 18.04, 20.04, 22.04
- CentOS 7, 8

## Atributos Configurables

| Atributo | Valor por defecto | Descripción |
|----------|-------------------|-------------|
| `wordpress.db.name` | wordpress | Nombre de la base de datos |
| `wordpress.db.user` | wp_user | Usuario de la BD |
| `wordpress.db.password` | wp_secure_password_2024 | Contraseña de la BD |
| `wordpress.site_title` | Mi Blog WordPress | Título del sitio |
| `wordpress.admin_user` | admin | Usuario administrador |
| `wordpress.admin_password` | admin_password_2024 | Contraseña admin |
| `wordpress.admin_email` | admin@example.com | Email del admin |

## Autor

TechOps Solutions - Actividad Grupal DevOps

## Licencia

Apache License 2.0
