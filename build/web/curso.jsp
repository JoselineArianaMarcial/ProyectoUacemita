<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("id_usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int idUsuario = (Integer) session.getAttribute("id_usuario");

    java.sql.Connection con = null;
    java.sql.PreparedStatement ps = null;
    java.sql.ResultSet rs = null;

    Class.forName("com.mysql.jdbc.Driver");
    con = java.sql.DriverManager.getConnection(
        "jdbc:mysql://localhost/uacemitaeventos",
        "root", ""
    );

    ps = con.prepareStatement(
        "SELECT e.id_evento, e.nombre_evento AS nombre, e.fecha, e.hora_inicio, e.hora_fin, e.lugar " +
        "FROM inscripciones i INNER JOIN eventos e ON i.id_evento = e.id_evento " +
        "WHERE i.id_usuario = ?"
    );
    ps.setInt(1, idUsuario);
    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Mis Inscripciones</title>


<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #f3e5f5;
        padding: 20px;
    }

    h1 {
        color: #EC407A;
        text-align: center;
    }

    table {
        width: 90%;
        margin: auto;
        border-collapse: collapse;
        background: white;
        border-radius: 10px;
        overflow: hidden;
    }

    th {
        background-color: #EC407A;
        color: white;
        padding: 12px;
    }

    td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    tr:hover {
        background-color: #fce4ec;
    }

    .btnEliminar {
        padding: 6px 12px;
        background: red;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: bold;
    }

    .btnEliminar:hover {
        background: darkred;
    }

    .botones {
        text-align: center;
        margin-top: 20px;
    }

    .btnRegresar {
        padding: 10px 18px;
        background: #000;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: bold;
    }

    .btnRegresar:hover {
        background: #EC407A;
    }
    
  
</style>

</head>
<body>

<h1>Mis Inscripciones</h1>

<table>
    <tr>
        <th>Evento</th>
        <th>Fecha</th>
        <th>Horario</th>
        <th>Lugar</th>
        <th>Eliminar</th>
    </tr>

<%
    while (rs.next()) {
        int id_evento = rs.getInt("id_evento");
%>
    <tr>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getString("fecha") %></td>
        <td><%= rs.getString("hora_inicio") + " - " + rs.getString("hora_fin") %></td>
        <td><%= rs.getString("lugar") %></td>

        <!-- Enviamos id_evento para eliminar -->
        <td>
            <a class="btnEliminar" href="eliminarInscripcion.jsp?id_evento=<%= id_evento %>">
                Eliminar
            </a>
        </td>
    </tr>
<%
    }
%>

</table>
<div class="botones">
    <a class="btnRegresar" href="eventos.jsp">Regresar</a>
</div>

</body>
</html>
