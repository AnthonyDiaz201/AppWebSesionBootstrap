<%@ page import="modelo.Usuario" %>
<%@ page session="true" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bienvenida</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow-lg p-4 text-center" style="width: 25rem; border-radius: 15px;">
        <h3 class="text-success mb-3">¡Hola, <%= usuario.getNombre() %>!</h3>
        <p class="text-muted">Tu correo es: <strong><%= usuario.getCorreo() %></strong></p>
        <a href="logout.jsp" class="btn btn-outline-danger mt-3 w-100">Cerrar sesión</a>
    </div>

</body>
</html>
