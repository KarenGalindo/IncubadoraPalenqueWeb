<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ingreso - Incubadora El Palenque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/estilos.css">
</head>
<body class="login-page">
<main class="login-shell">
    <section class="brand-panel">
        <p class="eyebrow">Incubadora El Palenque</p>
        <h1>Gestion web de usuarios</h1>
        <p>Modulo construido con JSP, Servlets, JDBC y MySQL.</p>
    </section>

    <section class="form-panel">
        <h2>Iniciar sesion</h2>

        <% if (request.getAttribute("mensajeError") != null) { %>
            <div class="alert"><%= request.getAttribute("mensajeError") %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <label for="correo">Correo</label>
            <input type="email" id="correo" name="correo" required placeholder="admin@palenque.com">

            <label for="contrasena">Password</label>
            <input type="password" id="contrasena" name="contrasena" required placeholder="hash_admin">

            <button class="btn btn-success" type="submit">Ingresar</button>
        </form>
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
