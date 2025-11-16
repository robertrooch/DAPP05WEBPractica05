<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.practica05.model.Empleado" %>
<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.EmpleadoDAO" %>

<%
    EmpleadoDAO empleadoDAO = DAOFactory.getEmpleadoDAO();
    List<Empleado> listaEmpleados = empleadoDAO.obtenerTodos();
%>

<html>
<head>
    <title>Gestion de Empleados</title>
</head>
<body>
    <h1>Lista de empleados</h1>
    <a href="formularioEmpleado.jsp">Agregar Nuevo Empleado</a>
    <a href="index.jsp" style="margin-left: 20px;">Volver al Inicio</a>
    <hr>
    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Direccion</th>
                <th>Telefono</th>
                <th>Departamento</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <% for (Empleado emp : listaEmpleados) { %>
                <tr>
                    <td><%= emp.getId() %></td>
                    <td><%= emp.getNombre() %></td>
                    <td><%= emp.getDireccion() %></td>
                    <td><%= emp.getTelefono() %></td>
                    <td><%= emp.getDepartamento().getNombre() %></td>
                    <td>
                        <a href="formularioEmpleado.jsp?id=<%= emp.getId() %>">Editar</a>
                        <a href="eliminarEmpleado.jsp?id=<%= emp.getId() %>" onclick="return confirm('¿Estás seguro?')">Eliminar</a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>
</body>
</html>