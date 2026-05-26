# Incubadora El Palenque - Proyecto Web

Proyecto Java Web desarrollado con Servlets, JSP, formularios HTML, JDBC y MySQL.

## Modulo codificado

Modulo de usuarios:

- Inicio de sesion.
- Registro de usuarios.
- Listado de usuarios.
- Edicion de usuarios.
- Eliminacion de usuarios.
- Uso de metodos GET y POST mediante servlets.
- Vistas JSP para formularios y resultados.

## Requisitos

- JDK 11 o superior.
- Apache Tomcat 9.
- MySQL.
- Maven.

## Base de datos

Importar el script incluido en el proyecto:

`database/SQL_INCUBADORA_PALENQUE.sql`

La conexion por defecto esta configurada asi:

- Base de datos: `incubadora_palenque`
- Usuario: `root`
- Password: `Dani123.`

Si tu MySQL usa otra clave, cambia los valores en:

`src/main/java/com/incubadoraelpalenque/conexion/ConexionBD.java`

## Ejecucion

1. Importar el proyecto como Maven Project en Eclipse.
2. Configurar Tomcat 9.
3. Ejecutar el proyecto en el servidor.
4. Abrir:

`http://localhost:8080/IncubadoraPalenqueWeb/`

Usuario de prueba segun el SQL:

- Correo: `admin@palenque.com`
- Password: `hash_admin`