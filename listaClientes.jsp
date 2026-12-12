<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.peluqueriastyleurban.cliente.Cliente" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Clientes</title>
</head>
<body>
    <h1>Clientes registrados</h1>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Apellido</th>
            <th>Telefono</th>
            <th>Correo</th>
            <th>Direccion</th>
            <th>Fecha registro</th>
        </tr>
        <%
            List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes");
            for (Cliente c : clientes) {
        %>
        <tr>
            <td><%= c.getIdCliente() %></td>
            <td><%= c.getNombre() %></td>
            <td><%= c.getApellido() %></td>
            <td><%= c.getTelefono() %></td>
            <td><%= c.getCorreo() %></td>
            <td><%= c.getDireccion() %></td>
            <td><%= c.getFechaRegistro() %></td>
        </tr>
        <%
            }
        %>
    </table>

    <br>
    <a href="index.html">Volver al formulario</a>
</body>
</html>