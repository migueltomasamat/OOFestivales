# Instrucciones para realizar el examen

A continuación, se detallan los pasos para poder configurar PHP Storm y Docker para el funcionamiento del proyecto.
1. Clonar el repositorio y abrirlo con PHPStorm.
2. Copiar el .env.example renombrarlo a .env
3. Rellenar las variables con los datos de vuestro usuario.
4. Para conocer el UID y GID del usuario ejecutar el comando `id`
5. Establecer el nombre de usuario, contraseña y nombre de la base de datos

## Conexión de PHPStorm al servicio Docker

En el apartado de servicios tenemos que configurar una conexión al servicio de docker
![Conexón a servicio Docker](.docker/img/ServicioDocker1.png)
![Datos de conexión a Docer](.docker/img/DatosServicioDocker2.png)

## Ejecutamos docker-compose.yml

Antes de ejecutar el docker-compose.yml aseguraros de hacer **Boton Derecho -> Down**en todas las pilas de contenedores que tengáis creadas y borrar los volúmenes.

Para que se cree la imagen necesaria, además de los contenedores tenemos que pulsar en el botón derecho sobre `docker-compose.yml` y seleccionamos la opción RUN

Tras unos minutos se habrá generado la imagen necesaria y se habrá instalado todos los contenedores.

## Ejecutamos composer update para instalar las librerías

Con los contenedores creados tenemos que entrar en la terminal del contenedor de PHP para poder instalar las librerías necesarias para trabajar en el proyecto.

```shell
composer update
```

## Creamos una conexión a la base de datos

Pulsamos en el icono de la base de datos que está en la barra derecha de la interfaz.

Creamos un nuevo Data Source y lo configuramos con los siguientes datos

```
Host: localhost
Port: 3310
User: [Usuario que hayáis puesto en el .env]
Password: [Contraseña que hayáis puesto en el .env]
Database: [Nombre de la BD que hayáis puesto en el .env]
```

## Ejecutamos el fichero sql contra la base de datos.

En la carpeta `sql` tenemos un script para poder ejecutar contra el *Data Source* que hemos creado y crear la base de datos.