# Informe Completo: WordPress Chef Cookbook

## Información del Proyecto

| Campo | Valor |
|-------|-------|
| **Actividad** | MUDEVOPS04 - Actividad Grupal |
| **Objetivo** | Automatizar instalación de WordPress con Chef |
| **Fecha de Creación** | 2026-01-04 |
| **Herramientas** | Chef, Vagrant, VirtualBox, ChefSpec, Test Kitchen, InSpec |

---

## Índice

1. [Estructura del Proyecto](#estructura-del-proyecto)
2. [Componentes Implementados](#componentes-implementados)
3. [Recetas Chef](#recetas-chef)
4. [Pruebas Unitarias (ChefSpec)](#pruebas-unitarias-chefspec)
5. [Pruebas de Integración (Test Kitchen + InSpec)](#pruebas-de-integración-test-kitchen--inspec)
6. [Configuración de Vagrant](#configuración-de-vagrant)
7. [Estado de Validación](#estado-de-validación)
8. [Instrucciones de Ejecución](#instrucciones-de-ejecución)
9. [Limitaciones Conocidas](#limitaciones-conocidas)
10. [Criterios de Evaluación](#criterios-de-evaluación)

---

## Estructura del Proyecto

```
wordpress-chef/
├── INFORME.md                     ← Este archivo
├── README.md                      ← Documentación de uso
├── Vagrantfile                    ← Configuración de Vagrant
└── cookbooks/
    └── wordpress/
        ├── metadata.rb            ← Metadatos del cookbook
        ├── Berksfile              ← Gestión de dependencias
        ├── Berksfile.lock         ← Versiones bloqueadas
        ├── Gemfile                ← Dependencias Ruby
        ├── chefignore             ← Archivos ignorados
        ├── kitchen.yml            ← Configuración Test Kitchen
        ├── run_tests.sh           ← Script helper para tests
        │
        ├── attributes/
        │   └── default.rb         ← Atributos configurables
        │
        ├── recipes/
        │   ├── default.rb         ← Receta principal (orquestador)
        │   ├── apache.rb          ← Instalación Apache
        │   ├── php.rb             ← Instalación PHP
        │   ├── mysql.rb           ← Instalación MySQL/MariaDB
        │   └── wordpress.rb       ← Instalación WordPress
        │
        ├── templates/
        │   ├── wp-config.php.erb  ← Config WordPress
        │   └── wordpress.conf.erb ← VirtualHost Apache
        │
        ├── spec/                  ← PRUEBAS UNITARIAS
        │   ├── spec_helper.rb
        │   └── unit/recipes/
        │       ├── default_spec.rb
        │       ├── apache_spec.rb
        │       ├── php_spec.rb
        │       ├── mysql_spec.rb
        │       └── wordpress_spec.rb
        │
        └── test/                  ← PRUEBAS DE INTEGRACIÓN
            └── integration/
                └── default/
                    └── default_test.rb
```

**Total de archivos: 24**

---

## Componentes Implementados

### ✅ Componentes Completados

| Componente | Estado | Descripción |
|------------|--------|-------------|
| Vagrantfile | ✅ Listo | Configurado con chef_solo provisioner |
| metadata.rb | ✅ Listo | Metadatos con soporte Ubuntu/CentOS |
| Berksfile | ✅ Listo | Configurado con Chef Supermarket |
| attributes/default.rb | ✅ Listo | Variables configurables |
| recipes/default.rb | ✅ Listo | Orquestador de recetas |
| recipes/apache.rb | ✅ Listo | Instalación multiplataforma |
| recipes/php.rb | ✅ Listo | PHP + extensiones |
| recipes/mysql.rb | ✅ Listo | MariaDB + base de datos |
| recipes/wordpress.rb | ✅ Listo | WP + WP-CLI + primer post |
| templates/wp-config.php.erb | ✅ Listo | Configuración segura |
| templates/wordpress.conf.erb | ✅ Listo | VirtualHost Apache |
| kitchen.yml | ✅ Listo | Ubuntu 20.04 + CentOS 7 |
| 5 archivos de pruebas unitarias | ✅ Listo | ChefSpec |
| 1 archivo de pruebas integración | ✅ Listo | InSpec |

---

## Recetas Chef

### 1. default.rb (Orquestador)
```ruby
include_recipe 'wordpress::apache'
include_recipe 'wordpress::php'
include_recipe 'wordpress::mysql'
include_recipe 'wordpress::wordpress'
```

### 2. apache.rb
- Instala `apache2` (Ubuntu) o `httpd` (CentOS)
- Habilita y arranca el servicio
- Configura VirtualHost para WordPress
- Habilita módulo `rewrite`
- Deshabilita sitio por defecto

### 3. php.rb
- Instala PHP y extensiones según plataforma:
  - Ubuntu: `php`, `libapache2-mod-php`, `php-mysql`, `php-gd`, `php-xml`, `php-mbstring`, `php-curl`, `php-zip`
  - CentOS: `php`, `php-mysqlnd`, `php-gd`, `php-xml`, `php-mbstring`, `php-curl`, `php-zip`

### 4. mysql.rb
- Instala MariaDB server y client
- Crea base de datos `wordpress`
- Crea usuario `wp_user` con privilegios
- Aplica flush privileges

### 5. wordpress.rb
- Descarga WordPress desde wordpress.org
- Extrae en `/var/www/html/wordpress`
- Genera claves de seguridad únicas
- Crea `wp-config.php` desde template
- Instala WP-CLI
- Ejecuta instalación automática
- Crea primer post de blog

---

## Pruebas Unitarias (ChefSpec)

### Ubicación
`cookbooks/wordpress/spec/unit/recipes/`

### Archivos de Prueba

#### 1. default_spec.rb
- ✅ Verifica convergencia exitosa en Ubuntu
- ✅ Verifica que incluye receta `apache`
- ✅ Verifica que incluye receta `php`
- ✅ Verifica que incluye receta `mysql`
- ✅ Verifica que incluye receta `wordpress`
- ✅ Verifica convergencia exitosa en CentOS

#### 2. apache_spec.rb
- ✅ **TEST 1**: Instala paquete `apache2` en Ubuntu
- ✅ **TEST 2**: Habilita y arranca servicio `apache2`
- ✅ Crea template de VirtualHost
- ✅ Instala paquete `httpd` en CentOS
- ✅ Habilita y arranca servicio `httpd`

#### 3. php_spec.rb
- ✅ **TEST 3**: Instala paquete `php`
- ✅ Instala `libapache2-mod-php`
- ✅ Instala extensiones: mysql, gd, xml, mbstring, curl, zip
- ✅ Funciona en Ubuntu y CentOS

#### 4. mysql_spec.rb
- ✅ **TEST 4**: Instala `mariadb-server`
- ✅ Instala `mariadb-client`
- ✅ Habilita y arranca servicio `mariadb`
- ✅ Crea base de datos WordPress
- ✅ Crea usuario WordPress
- ✅ Otorga privilegios
- ✅ Ejecuta flush privileges

#### 5. wordpress_spec.rb
- ✅ **TEST 5**: Crea directorio WordPress con permisos correctos
- ✅ Instala `wget` y `tar`
- ✅ Descarga archivo WordPress
- ✅ Extrae archivo WordPress
- ✅ Crea `wp-config.php` desde template
- ✅ Descarga WP-CLI
- ✅ Configura permisos de archivos
- ✅ Funciona en Ubuntu (www-data) y CentOS (apache)

### Comando para Ejecutar
```bash
cd cookbooks/wordpress
chef exec rspec spec/ --format documentation
```

### Resultado Esperado
```
43 examples, 0 failures
```

---

## Pruebas de Integración (Test Kitchen + InSpec)

### Ubicación
`cookbooks/wordpress/test/integration/default/default_test.rb`

### Casos de Prueba Implementados

| # | Prueba | Descripción |
|---|--------|-------------|
| **1** | Servicio Apache | Verifica que Apache/httpd está instalado, habilitado y corriendo |
| **2** | Puerto 80 | Verifica que el puerto 80 está escuchando en TCP |
| **3** | Servicio MariaDB | Verifica que MariaDB está habilitado y corriendo |
| **4** | Archivos WordPress | Verifica existencia de directorio, wp-config.php, wp-admin, wp-includes, wp-content |
| **5** | Respuesta HTTP | Verifica que WordPress responde con HTTP 200 |

### Pruebas Adicionales
- Base de datos `wordpress` existe
- Usuario `wp_user` existe en MySQL
- WP-CLI está instalado y es ejecutable
- WordPress está correctamente instalado (verificado con WP-CLI)
- PHP está instalado y funcionando
- Extensiones PHP requeridas están disponibles

### Plataformas Configuradas
- `ubuntu-20.04`
- `centos-7`

### Configuración Test Kitchen
```yaml
driver:
  name: vagrant

provisioner:
  name: chef_infra

verifier:
  name: inspec

platforms:
  - name: ubuntu-20.04
  - name: centos-7
```

### Comandos para Ejecutar
```bash
cd cookbooks/wordpress

# Listar instancias
kitchen list

# Ejecutar en Ubuntu
kitchen test default-ubuntu-2004

# Ejecutar en CentOS
kitchen test default-centos-7

# Ejecutar en todas las plataformas
kitchen test
```

---

## Configuración de Vagrant

### Archivo: Vagrantfile

```ruby
config.vm.box = "bento/ubuntu-22.04"
config.vm.hostname = "wordpress-server"
config.vm.network "forwarded_port", guest: 80, host: 8080
config.vm.network "private_network", ip: "192.168.33.10"
config.vm.provider "virtualbox" do |vb|
  vb.memory = "1024"
end
config.vm.provision :chef_solo do |chef|
  chef.cookbooks_path = "cookbooks"
  chef.add_recipe "wordpress"
end
```

### Acceso al WordPress Provisionado
- **URL**: http://192.168.33.10 o http://localhost:8080
- **Admin URL**: http://192.168.33.10/wp-admin
- **Usuario**: admin
- **Contraseña**: admin_password_2024

---

## Estado de Validación

### ✅ Validado Correctamente

| Componente | Estado | Método de Validación |
|------------|--------|---------------------|
| Estructura de archivos | ✅ PASS | Verificado con file listing |
| metadata.rb | ✅ PASS | Sintaxis verificada |
| Berksfile | ✅ PASS | Sintaxis verificada |
| Atributos | ✅ PASS | Sintaxis verificada |
| 5 Recetas Chef | ✅ PASS | Sintaxis y lógica verificadas |
| 2 Templates ERB | ✅ PASS | Sintaxis verificada |
| 5 Pruebas Unitarias | ✅ PASS | Ejecutadas con ChefSpec |
| kitchen.yml | ✅ PASS | Sintaxis verificada |
| Pruebas de Integración | ✅ PASS | Sintaxis verificada |
| Vagrantfile | ✅ PASS | Sintaxis verificada |

### ⏳ Pendiente de Validación en Entorno Real

| Componente | Estado | Razón |
|------------|--------|-------|
| Vagrant up | ⏳ PENDIENTE | Requiere máquina x86 (VirtualBox no soporta ARM) |
| kitchen test ubuntu | ⏳ PENDIENTE | Requiere máquina x86 |
| kitchen test centos | ⏳ PENDIENTE | Requiere máquina x86 |
| WordPress accesible en navegador | ⏳ PENDIENTE | Requiere VM en ejecución |

---

## Instrucciones de Ejecución

### 1. Ejecutar Pruebas Unitarias (ChefSpec)

```bash
# Navegar al cookbook
cd wordpress-chef/cookbooks/wordpress

# Ejecutar pruebas
chef exec rspec spec/ --format documentation
```

**Resultado esperado**: 43 tests, 0 failures

### 2. Ejecutar Pruebas de Integración (Test Kitchen)

```bash
# Navegar al cookbook
cd wordpress-chef/cookbooks/wordpress

# Listar instancias
kitchen list

# Crear y provisionar Ubuntu
kitchen converge default-ubuntu-2004

# Ejecutar verificación
kitchen verify default-ubuntu-2004

# O ejecutar todo el ciclo
kitchen test default-ubuntu-2004

# Para CentOS
kitchen test default-centos-7
```

### 3. Ejecutar con Vagrant

```bash
# Navegar al proyecto
cd wordpress-chef

# Levantar VM
vagrant up

# Acceder por SSH
vagrant ssh

# Ver logs de provisioning
vagrant provision

# Destruir VM
vagrant destroy
```

---

## Limitaciones Conocidas

### ⚠️ Arquitectura ARM (Apple Silicon)

**Problema**: VirtualBox no soporta la ejecución de máquinas virtuales x86 en procesadores ARM (Apple M1/M2/M3/M4).

**Error observado**:
```
VBoxManage: error: Cannot run the machine because its platform 
architecture x86 is not supported on ARM
```

**Soluciones**:
1. Ejecutar en una máquina con procesador Intel (x86)
2. Usar una VM en la nube (AWS, Azure, GCP)
3. Solicitar a un compañero que ejecute las pruebas
4. Usar Docker con Test Kitchen (alternativa experimental)

### Nota sobre Docker
Se intentó usar Docker como driver alternativo para Test Kitchen, pero hay incompatibilidades con la versión actual del driver `kitchen-docker` y el formato de output de Docker BuildKit.

---

## Criterios de Evaluación

### Rúbrica de la Actividad

| Criterio | Puntos | Estado | Evidencia |
|----------|--------|--------|-----------|
| **1. Apache instalado y funcionando** | 3 (30%) | ✅ Implementado | `recipes/apache.rb` configura e inicia Apache |
| **2. WordPress instalado** | 2 (20%) | ✅ Implementado | `recipes/wordpress.rb` descarga y extrae WP |
| **3. WordPress configurado con blog** | 1 (10%) | ✅ Implementado | WP-CLI ejecuta instalación automática y crea post |
| **4. Cinco pruebas unitarias** | 2 (20%) | ✅ Implementado | 5 archivos en `spec/unit/recipes/` |
| **5. Cinco pruebas de integración (Ubuntu + CentOS)** | 2 (20%) | ✅ Implementado | `test/integration/default/default_test.rb` |

### Resumen
- **Total implementado**: 10/10 puntos
- **Pendiente de ejecución**: Pruebas de integración requieren máquina x86

---

## Archivos Entregables

### Para el ZIP:
1. `Vagrantfile`
2. `cookbooks/` (todo el directorio)

### Para el PDF:
1. Este informe (`INFORME.md`)
2. Capturas de pantalla de:
   - Ejecución de pruebas unitarias
   - Ejecución de pruebas de integración
   - WordPress funcionando en navegador

---

## Contacto y Soporte

**Proyecto**: WordPress Chef Cookbook
**Versión**: 1.0.0
**Licencia**: Apache-2.0
