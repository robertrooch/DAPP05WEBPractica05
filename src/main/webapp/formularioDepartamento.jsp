<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.practica05.model.Departamento" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>
<%@ page import="com.practica05.util.DAOFactory" %>

<%
    Departamento departamento = new Departamento();
    String tituloPagina = "Agregar Nuevo Departamento";

    String idStr = request.getParameter("id");
    if (idStr != null && !idStr.isEmpty()) {
        DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO();
        departamento = deptoDAO.obtenerPorId(Integer.parseInt(idStr));
        tituloPagina = "Editar Departamento";
    }
%>

<html>
<head>
    <title><%= tituloPagina %></title>
</head>
<body>
    <h1><%= tituloPagina %></h1>
    <a href="departamentos.jsp">Volver a la lista</a>
    <hr>

    <form action="guardarDepartamento.jsp" method="post">
        <%-- Campo oculto para el ID en modo edición --%>
        <% if (departamento.getId() != null && departamento.getId() > 0) { %>
            <input type="hidden" name="id" value="<%= departamento.getId() %>" />
        <% } %>

        <label for="nombre">Nombre del Departamento:</label>
        <input type="text" id="nombre" name="nombre" value="<%= departamento.getNombre() != null ? departamento.getNombre() : "" %>" required>

        <br><br>
        <button type="submit">Guardar</button>
    </form>
</body>
</html>