<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.EmpleadoDAO" %>
<%
    // 1. Obtener el ID del empleado a eliminar
    String idStr = request.getParameter("id");
    if (idStr != null && !idStr.isEmpty()) {
        int empleadoId = Integer.parseInt(idStr);

        // 2. Obtener DAO y llamar al método de eliminación
        EmpleadoDAO empleadoDAO = DAOFactory.getEmpleadoDAO();
        empleadoDAO.eliminar(empleadoId);
    }

    // 3. Redirigir de vuelta a la lista de departamentos
    response.sendRedirect("empleados.jsp");
%>