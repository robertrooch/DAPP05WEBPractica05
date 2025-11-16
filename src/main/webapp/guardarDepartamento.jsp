<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>
<%@ page import="com.practica05.model.Departamento" %>
<%
    // 1. Obtener parámetros
    String idStr = request.getParameter("id");
    String nombre = request.getParameter("nombre");

    // 2. Obtener DAO
    DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO();

    // 3. Crear objeto del modelo
    Departamento depto = new Departamento();
    depto.setNombre(nombre);

    // 4. Decidir si es actualización o inserción
    if (idStr != null && !idStr.isEmpty()) {
        depto.setId(Integer.parseInt(idStr));
        deptoDAO.actualizar(depto);
    } else {
        deptoDAO.guardar(depto);
    }

    // 5. Redirigir a la lista
    response.sendRedirect("departamentos.jsp");
%>