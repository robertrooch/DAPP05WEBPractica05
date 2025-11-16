<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.practica05.model.Departamento" %>
<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>

<%
    DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO();
    List<Departamento> listaDepartamentos = deptoDAO.obtenerTodos();
%>

<html>
<head>
    <title>Gestión de Departamentos</title>
</head>
<body>
    <h1>Lista de Departamentos</h1>
    <a href="formularioDepartamento.jsp">Agregar Nuevo Departamento</a>
    <a href="index.jsp" style="margin-left: 20px;">Volver al Inicio</a>
    <hr>
    <table border="1" style="width: 50%;">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <% for (Departamento depto : listaDepartamentos) { %>
                <tr>
                    <td><%= depto.getId() %></td>
                    <td><%= depto.getNombre() %></td>
                    <td>
                        <a href="formularioDepartamento.jsp?id=<%= depto.getId() %>">Editar</a>
                        <%-- El enlace para eliminar irá a una página de procesamiento --%>
                        <a href="eliminarDepartamento.jsp?id=<%= depto.getId() %>" 
                           onclick="return confirm('¿Estás seguro? Eliminar un departamento también eliminará a todos sus empleados.')">Eliminar</a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>
</body>
</html>