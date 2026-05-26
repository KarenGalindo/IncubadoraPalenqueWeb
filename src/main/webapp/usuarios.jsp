<%@ page import="java.util.List" %>
<%@ page import="com.incubadoraelpalenque.modelo.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Usuarios - Incubadora El Palenque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= contextPath %>/assets/css/estilos.css">
</head>
<body>
<header class="topbar">
    <div>
        <p class="eyebrow">Modulo de usuarios</p>
        <h1>Incubadora El Palenque</h1>
    </div>
    <nav>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/menu">Menu</a>
        <a class="btn btn-warning" href="<%= contextPath %>/usuarios?accion=nuevo">Nuevo usuario</a>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/logout">Salir</a>
    </nav>
</header>

<main class="content">
    <% if (request.getAttribute("mensajeError") != null) { %>
        <div class="alert"><%= request.getAttribute("mensajeError") %></div>
    <% } %>

    <section class="table-panel">
        <div class="section-heading">
            <h2>Usuarios registrados</h2>
            <span><%= usuarios == null ? 0 : usuarios.size() %> registros</span>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Rol</th>
                    <th>Nombre de usuario</th>
                    <th>Correo</th>
                    <th>Acciones</th>
                </tr>
                </thead>
                <tbody>
                <% if (usuarios != null && !usuarios.isEmpty()) {
                    for (Usuario usuario : usuarios) { %>
                    <tr>
                        <td><%= usuario.getIdUsuario() %></td>
                        <td><%= usuario.getIdRol() %></td>
                        <td><%= usuario.getNombreUsuario() %></td>
                        <td><%= usuario.getCorreo() %></td>
                        <td class="actions">
                            <a href="<%= contextPath %>/usuarios?accion=editar&id=<%= usuario.getIdUsuario() %>">Editar</a>
                            <a class="danger" href="<%= contextPath %>/usuarios?accion=eliminar&id=<%= usuario.getIdUsuario() %>"
                               onclick="return confirm('Desea eliminar este usuario?')">Eliminar</a>
                        </td>
                    </tr>
                <%  }
                } else { %>
                    <tr>
                        <td colspan="5" class="empty">No hay usuarios registrados.</td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
