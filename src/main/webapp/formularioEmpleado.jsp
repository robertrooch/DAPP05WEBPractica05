<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.practica05.model.Empleado" %>
<%@ page import="com.practica05.model.Departamento" %>
<%@ page import="com.practica05.dao.EmpleadoDAO" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>
<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="java.util.List" %>

<%
    // 1. Inicializamos variables para el modo "Crear"
    Empleado empleado = new Empleado();
    String tituloPagina = "Agregar Nuevo Empleado";

    // 2. Obtenemos los DAOs desde nuestra fábrica
    EmpleadoDAO empleadoDAO = DAOFactory.getEmpleadoDAO();
    DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO();

    // 3. Verificamos si nos enviaron un ID para modo "Editar"
    String idStr = request.getParameter("id");
    if (idStr != null && !idStr.isEmpty()) {
        int empleadoId = Integer.parseInt(idStr);
        empleado = empleadoDAO.obtenerPorId(empleadoId);
        tituloPagina = "Editar Empleado";
    }

    // 4. Obtenemos la lista de todos los departamentos para el <select>
    List<Departamento> listaDepartamentos = deptoDAO.obtenerTodos();
%>

<html>
<head>
    <title><%= tituloPagina %></title>
    <style>
        body { font-family: sans-serif; margin: 2em; }
        form { display: grid; grid-template-columns: 150px 300px; gap: 10px; }
        label { text-align: right; }
        button { grid-column: 2; width: 100px; }
    </style>
</head>
<body>

    <h1><%= tituloPagina %></h1>
    <a href="empleados.jsp">Volver a la lista</a>
    <hr>

    <%-- El action apunta a nuestra página de procesamiento --%>
    <form action="guardarEmpleado.jsp" method="post">
    
        <% if (empleado.getId() != null && empleado.getId() > 0) { %>
            <input type="hidden" name="id" value="<%= empleado.getId() %>" />
        <% } %>

        <label for="nombre">Nombre:</label>
        <input type="text" id="nombre" name="nombre" value="<%= empleado.getNombre() != null ? empleado.getNombre() : "" %>" required>

        <label for="direccion">Dirección:</label>
        <input type="text" id="direccion" name="direccion" value="<%= empleado.getDireccion() != null ? empleado.getDireccion() : "" %>">

        <label for="telefono">Teléfono:</label>
        <input type="text" id="telefono" name="telefono" value="<%= empleado.getTelefono() != null ? empleado.getTelefono() : "" %>">

        <label for="id_departamento">Departamento:</label>
        <select id="id_departamento" name="id_departamento" required>
            <option value="">Seleccione un departamento...</option>
            <% for (Departamento depto : listaDepartamentos) {
                String selected = "";
                if (empleado.getDepartamento() != null && empleado.getDepartamento().getId() == depto.getId()) {
                    selected = "selected";
                }
            %>
                <option value="<%= depto.getId() %>" <%= selected %>><%= depto.getNombre() %></option>
            <% } %>
        </select>

        <div></div>
        <button type="submit">Guardar</button>
    </form>

</body>
</html>