<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String nombreModulo = (String) request.getAttribute("nombreModulo");
    String contextPath = request.getContextPath();
    String tituloEncabezado = "MODULO DE " + nombreModulo.toUpperCase();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= nombreModulo %> - Incubadora El Palenque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= contextPath %>/assets/css/estilos.css">
</head>
<body>
<header class="topbar">
    <div>
        <p class="eyebrow"><%= tituloEncabezado %></p>
        <h1>Incubadora El Palenque</h1>
    </div>
    <nav>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/menu">Menu</a>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/logout">Salir</a>
    </nav>
</header>

<main class="content narrow">
    <section class="form-panel wide">
        <h2>Modulo <%= nombreModulo %></h2>
        <p class="muted-text">Pantalla base creada para ingresar al modulo. Aqui se puede continuar con el formulario y listado correspondiente.</p>
        <a class="btn btn-success" href="<%= contextPath %>/menu">Volver al menu</a>
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
