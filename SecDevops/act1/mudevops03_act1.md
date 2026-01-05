Actividad 1. Análisis de tráfico

Objetivos

En esta actividad tomarás contacto directo con la pila de protocolos del modelo TCP/IP, básico para cualquier administrador de sistemas o redes. Te permitirá plasmar en un entorno real los conceptos de protocolos de red vistos en la asignatura.

Descripción de la actividad y pautas de elaboración

Siguiendo el contexto del proyecto transversal de la empresa FinTech Solutions S.A., proyecto de desarrollo y despliegue automatizado de una aplicación web segura para gestión financiera, en el ámbito DevOps, y desarrollado por la empresa de desarrollo software TechOps Solutions; se plantea en esta actividad la realización de unas primeras pruebas de red dentro de los entornos de desarrollo/devlopment, preproducción/staging y, finalmente, producción/production.

Con estas pruebas se pretende monitorizar y controlar que toda infraestructura de red es correcta y que no existen problemas de conectividad, de acceso o incluso de latencia por parte de las máquinas que forman parte de los diferentes entornos de despliegue (bien sea de uso interno, como development o staging; o bien de uso público, como production).

Para ello, se lanzarán una serie de máquinas virtuales en cada uno de los entornos y se realizarán algunas pruebas que se validarán mediante la captura de tráfico del propio entorno.

Sigue los siguientes pasos para montar el entorno de prueba dentro de cada contexto.

- Instala dos máquinas virtuales Ubuntu con VirtualBox. La VM1 debe tener entorno de escritorio y en ella instalarás Wireshark. La VM2 puede no tener entorno gráfico, como prefieras.

- Anota las direcciones IP de ambas máquinas. Deben estar en la misma subred, así que asegúrate de que la configuración de red de VirtualBox es la misma.

- Instala Wireshark en una de las máquinas virtuales (si solo una tiene escritorio gráfico, hazlo en esta).

- Arranca una captura de prueba en Wireshark sin ningún filtro y haz un ping desde una de las máquinas a la otra. Da igual quién inicie el tráfico: deberías ver el tráfico en la ventana de Wireshark.

Ahora ya tienes el entorno de prueba en marcha. El siguiente objetivo es capturar diferentes tipos de tráfico e identificar las tramas de cada protocolo. En todos los siguientes casos, inicia una captura nueva para que el tráfico antiguo no te despiste.

- Comprobación de conexión local mediante el uso del protocolo ARP: en la VM1, haz un ping al gateway de la subred (lo normal es que si la IP de la VM es 192.168.100.23, el gateway será 192.168.100.1). Localiza la petición con la que el cliente pregunta por la dirección MAC de la máquina con la IP de destino.

- Comprobación de conectividad externa mediante el uso del protocolo DNS: en la VM1, ejecuta ping www.google.com. Debes localizar la trama que contiene la petición DNS que solicita la dirección www.google.com, así como la trama que contiene la respuesta.

- Comprobación del servicio web mediante el uso del protocolo HTTP: en la VM1, arranca un servidor HTTP sencillo con python3 -m http.server 8000. Este servidor aceptará peticiones en el puerto 8000 y responderá con los archivos en el directorio donde lo has arrancado. Crea entonces un archivo file.txt en ese directorio (puede ser la home, por ejemplo), y añade una línea de texto a ese archivo. Ahora, desde la VM2, accede a ese fichero con la URL http://<ip_del_servidor>:8000/file.txt. Puedes usar un navegador gráfico, como Firefox, o un cliente de línea de comandos, por ejemplo, wget http://<ip_del_servidor>:8000/file.txt. Una vez lanzada la petición, localiza en Wireshark la petición del cliente y el contenido de la respuesta. HTTP es un protocolo de texto plano así que podrás leer el comando GET directamente.

- Reproduce este último ejercicio intercambiado los roles de servidor y cliente: arranca el servidor HTTP en la VM2 y ejecuta la petición de cliente en la VM1. Localiza las mismas tramas que en el caso anterior.

- Comprobación de acceso y comunicación entre máquinas mediante Telnet: en la máquina con Wireshark, arranca un servidor con netcat que vuelque en un archivo todo lo que reciba en el puerto 8080: nc -l 8080 > file.out. En la otra máquina, crea un archivo file.in con una línea de texto y ejecuta nc <ip_servidor_nc> 8080 < file.in. Comprueba que el fichero file.out contiene el texto del fichero file.in. Habrás usado una conexión TCP sin ningún protocolo concreto de aplicación para transmitir contenido binario entre dos máquinas. Localiza las peticiones en Wireshark y comprueba que, una vez abierta la conexión TCP, el contenido del fichero se transmite sin tramas de control adicionales.

Extensión

De cada ejercicio se esperan entre una y tres capturas de pantalla. No es necesario incluir los comandos que hayas usado a menos que sean diferentes a los del enunciado.

Rúbrica

| Análisis de tráfico | Descripción | Puntuación máxima   (puntos) | Peso % |
| --- | --- | --- | --- |
| Criterio 1 | El entorno de prueba funciona | 3 | 30% |
| Criterio 2 | Ejercicios 1, 2 y 4 | 3 | 30% |
| Criterio 3 | Ejercicios 3 y 5 | 4 | 40% |
|  |  | 10 | 100 % |
