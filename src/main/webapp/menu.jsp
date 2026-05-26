<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu principal - Incubadora El Palenque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= contextPath %>/assets/css/estilos.css">
</head>
<body class="menu-page">
<header class="topbar menu-topbar">
    <div>
        <p class="eyebrow">MENU PRINCIPAL</p>
        <h1>Incubadora El Palenque</h1>
    </div>
    <nav>
        <a class="btn btn-outline-secondary" href="<%= contextPath %>/logout">Salir</a>
    </nav>
</header>

<main class="menu-content">
    <section class="menu-nav">
        <nav class="menu-links">
            <a href="<%= contextPath %>/ventas">Ventas</a>
            <a href="<%= contextPath %>/inventario">Inventarios</a>
            <a href="<%= contextPath %>/proveedores">Proveedores</a>
            <a href="<%= contextPath %>/usuarios">Usuarios</a>
        </nav>

        <div class="social-links" aria-label="Redes sociales">
            <span class="social-icon whatsapp">W</span>
            <span class="social-icon facebook">f</span>
            <span class="social-icon instagram">◎</span>
        </div>
    </section>

    <section class="menu-hero">
        <div class="menu-title">
            <p>Welcome</p>
            <h2>Incubadora<br>El Palenque</h2>
        </div>

        <img src="<%= contextPath %>/assets/img/huevos.png" alt="Huevos de gallina">
        <img src="<%= contextPath %>/assets/img/pollitos.png" alt="Pollitos">
        <img src="<%= contextPath %>/assets/img/gallinas.png" alt="Gallinas">
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
