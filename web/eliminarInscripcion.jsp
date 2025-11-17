<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%
if (session.getAttribute("id_usuario") == null) {
    response.sendRedirect("index.jsp");
    return;
}

int idUsuario = (Integer) session.getAttribute("id_usuario");
String idEventoStr = request.getParameter("id_evento");

if (idEventoStr == null) {
    out.println("<h3>No se recibió el evento a eliminar.</h3>");
    return;
}

int idEvento = Integer.parseInt(idEventoStr);

String nombreEvento = "";

try {
    Class.forName("com.mysql.jdbc.Driver");
    java.sql.Connection con = java.sql.DriverManager.getConnection(
        "jdbc:mysql://localhost/uacemitaeventos",
        "root", ""
    );

    // Obtener nombre del evento (opcional, para mostrarlo en la página)
    java.sql.PreparedStatement psEvento = con.prepareStatement(
        "SELECT nombre_evento FROM eventos WHERE id_evento = ?"
    );
    psEvento.setInt(1, idEvento);
    java.sql.ResultSet rsEvento = psEvento.executeQuery();
    if (rsEvento.next()) {
        nombreEvento = rsEvento.getString("nombre_evento");
    }

    // Eliminar inscripción
    java.sql.PreparedStatement ps = con.prepareStatement(
        "DELETE FROM inscripciones WHERE id_usuario = ? AND id_evento = ?"
    );
    ps.setInt(1, idUsuario);
    ps.setInt(2, idEvento);
    ps.executeUpdate();

} catch (Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Inscripción Eliminada</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f3e5f5;
            text-align: center;
            padding: 40px;
        }
        h2 {
            color: #EC407A; /* color exito */
        }
        a {
            padding: 10px 20px;
            background: black;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            margin: 10px;
        }
        a:hover {
            background: #EC407A;
        }
        .box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 50%;
            margin: auto;
            box-shadow: 0 0 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Inscripción eliminada correctamente.</h2>
        <% if (!nombreEvento.isEmpty()) { %>
            <p><b>Evento:</b> <%= nombreEvento %></p>
        <% } %>
        <a href="curso.jsp">Volver a mis inscripciones</a>
    </div>
</body>
</html>
