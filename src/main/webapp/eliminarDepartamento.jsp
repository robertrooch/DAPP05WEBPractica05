<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>
<%
    // 1. Obtener el ID del departamento a eliminar
    String idStr = request.getParameter("id");
    if (idStr != null && !idStr.isEmpty()) {
        int deptoId = Integer.parseInt(idStr);

        // 2. Obtener DAO y llamar al método de eliminación
        DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO();
        deptoDAO.eliminar(deptoId);
    }

    // 3. Redirigir de vuelta a la lista de departamentos
    response.sendRedirect("departamentos.jsp");
%>