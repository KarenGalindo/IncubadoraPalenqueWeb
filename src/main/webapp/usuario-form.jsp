<%@ page import="com.incubadoraelpalenque.modelo.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Usuario usuario = (Usuario) request.getAttribute("usuario");
    String accionFormulario = (String) request.getAttribute("accionFormulario");
    boolean esEdicion = usuario != null && "actualizar".equals(accionFormulario);
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= esEdicion ? "Editar" : "Registrar" %> usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= contextPath %>/assets/css/estilos.css">
</head>
<body>
<header class="topbar">
    <div>
        <p class="eyebrow">Modulo de usuarios</p>
        <h1><%= esEdicion ? "Editar usuario" : "Registrar usuario" %></h1>
    </div>
    <nav>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/menu">Menu</a>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/usuarios">Volver</a>
    </nav>
</header>

<main class="content narrow">
    <section class="form-panel wide">
        <% if (request.getAttribute("mensajeError") != null) { %>
            <div class="alert"><%= request.getAttribute("mensajeError") %></div>
        <% } %>

        <form action="<%= contextPath %>/usuarios" method="post">
            <input type="hidden" name="accion" value="<%= esEdicion ? "actualizar" : "insertar" %>">

            <% if (esEdicion) { %>
                <input type="hidden" name="idUsuario" value="<%= usuario.getIdUsuario() %>">
            <% } %>

            <label for="idRol">Rol</label>
            <select id="idRol" name="idRol" required>
                <option value="1" <%= usuario != null && usuario.getIdRol() == 1 ? "selected" : "" %>>Administrador</option>
                <option value="2" <%= usuario != null && usuario.getIdRol() == 2 ? "selected" : "" %>>Empleado</option>
                <option value="3" <%= usuario != null && usuario.getIdRol() == 3 ? "selected" : "" %>>Cliente</option>
            </select>

            <label for="nombreUsuario">Nombre de usuario</label>
            <input type="text" id="nombreUsuario" name="nombreUsuario" required
                   value="<%= usuario != null ? usuario.getNombreUsuario() : "" %>">

            <label for="correo">Correo</label>
            <input type="email" id="correo" name="correo" required
                   value="<%= usuario != null ? usuario.getCorreo() : "" %>">

            <label for="contrasena">Password</label>
            <input type="text" id="contrasena" name="contrasena" required
                   value="<%= usuario != null ? usuario.getContrasena() : "" %>">

            <button class="btn btn-success" type="submit"><%= esEdicion ? "Guardar cambios" : "Registrar usuario" %></button>
        </form>
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
