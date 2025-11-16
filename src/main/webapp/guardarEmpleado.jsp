<%@ page import="com.practica05.model.Empleado" %>
<%@ page import="com.practica05.util.DAOFactory" %>
<%@ page import="com.practica05.dao.EmpleadoDAO" %>
<%@ page import="com.practica05.model.Departamento" %>
<%@ page import="com.practica05.dao.DepartamentoDAO" %>

<%
    // 1. Obtener parámetros del formulario
    String idStr = request.getParameter("id");
    String nombre = request.getParameter("nombre");
    String direccion = request.getParameter("direccion");
    String telefono = request.getParameter("telefono");
    int idDepartamento = Integer.parseInt(request.getParameter("id_departamento"));

    // 2. Obtener DAOs
    EmpleadoDAO empleadoDAO = DAOFactory.getEmpleadoDAO();
    DepartamentoDAO deptoDAO = DAOFactory.getDepartamentoDAO(); // Necesitarás implementarlo

    // 3. Crear objetos del modelo
    Departamento depto = deptoDAO.obtenerPorId(idDepartamento);
    Empleado empleado = new Empleado();
    empleado.setNombre(nombre);
    empleado.setDireccion(direccion);
    empleado.setTelefono(telefono);
    empleado.setDepartamento(depto);

    // 4. Decidir si es una actualización o una inserción
    if (idStr != null && !idStr.isEmpty()) {
        // Actualización
        empleado.setId(Integer.parseInt(idStr));
        empleadoDAO.actualizar(empleado);
    } else {
        // Creación
        empleadoDAO.guardar(empleado);
    }

    // 5. Redirigir a la lista principal
    response.sendRedirect("empleados.jsp");
%>