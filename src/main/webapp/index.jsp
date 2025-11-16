<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Inicio - Sistema de Gestión</title>
    <style>
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .container { text-align: center; border: 1px solid #ccc; padding: 40px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h1 { margin-top: 0; }
        a { display: inline-block; margin: 10px; padding: 12px 25px; background-color: #007bff; color: white; text-decoration: none; border-radius: 5px; }
        a:hover { background-color: #0056b3; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Bienvenido al Sistema de Gestión</h1>
        <p>Seleccione la sección que desea administrar:</p>
        <div>
            <a href="empleados.jsp">Gestionar Empleados</a>
            <a href="departamentos.jsp">Gestionar Departamentos</a>
        </div>
    </div>
</body>
</html>