<%-- 
Sistema: Taller Fénix Diesel
Autor: Gabriel Rojas
Programa: Análisis y Desarrollo de Software
Descripción: Página JSP para registrar y visualizar clientes del sistema.
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>

<%
    // Crear lista de clientes si no existe
    if (application.getAttribute("listaClientes") == null) {
        application.setAttribute("listaClientes", new ArrayList<String>());
    }

    // Obtener lista de clientes
    List<String> lista = (List<String>) application.getAttribute("listaClientes");

    // Guardar cliente cuando se envía el formulario
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");

        // Validación de campos
        if (nombre != null && telefono != null && correo != null &&
            !nombre.isEmpty() && !telefono.isEmpty() && !correo.isEmpty()) {

            lista.add(nombre + " - " + telefono + " - " + correo);
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Clientes - Taller Fénix Diesel</title>

<style>
body { font-family: Arial; background:#111; color:white; text-align:center; }
header { background:#ff6a00; padding:20px; font-size:24px; }
form { margin:30px auto; background:#1f1f1f; padding:20px; width:350px; border-radius:10px; }
input { width:90%; padding:8px; margin:8px 0; border:none; border-radius:5px; }
button { padding:10px; background:#ff6a00; border:none; color:white; cursor:pointer; }
table { margin:30px auto; border-collapse:collapse; }
th, td { border:1px solid #555; padding:8px; }
th { background:#333; }
a { color:#ff6a00; text-decoration:none; }
</style>

</head>

<body>

<header>Registro de Clientes - Taller Fénix Diesel</header>

<!-- Formulario para registrar clientes -->
<form method="post">
<input type="text" name="nombre" placeholder="Nombre completo" required>
<input type="text" name="telefono" placeholder="Teléfono" required>
<input type="email" name="correo" placeholder="Correo electrónico" required>

<button type="submit">Guardar Cliente</button>
</form>

<h2>Lista de Clientes</h2>

<table>

<tr>
<th>Datos del Cliente</th>
</tr>

<%
    for (String cliente : lista) {
%>

<tr>
<td><%= cliente %></td>
</tr>

<%
    }
%>

</table>

<br>

<a href="index.html">Volver al inicio</a>

</body>
</html>