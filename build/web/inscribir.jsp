<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%
if (session.getAttribute("id_usuario") == null) {
    response.sendRedirect("index.jsp");
    return;
}

String idEventoStr = request.getParameter("id_evento");
if (idEventoStr == null) {
    out.println("<h3>No se recibió ID del evento.</h3>");
    return;
}

int idEvento = Integer.parseInt(idEventoStr);
int idUsuario = (Integer) session.getAttribute("id_usuario");

java.sql.Connection con = null;
java.sql.PreparedStatement ps = null;
java.sql.ResultSet rs = null;

String mensaje = "";
boolean exito = false; // true = inscripción exitosa, false = ya inscrita

String nombre = "", fecha = "", horario = "", lugar = "";

try {
    Class.forName("com.mysql.jdbc.Driver");
    con = java.sql.DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos", "root", "");

    // Obtener datos del evento
    ps = con.prepareStatement("SELECT nombre_evento AS nombre, fecha, hora_inicio, hora_fin, lugar FROM eventos WHERE id_evento = ?");
    ps.setInt(1, idEvento);
    rs = ps.executeQuery();

    if (rs.next()) {
        nombre = rs.getString("nombre");
        fecha = rs.getString("fecha");
        horario = rs.getString("hora_inicio") + " - " + rs.getString("hora_fin");
        lugar = rs.getString("lugar");
    }

    // Validar si ya está inscrito
    ps = con.prepareStatement("SELECT COUNT(*) AS total FROM inscripciones WHERE id_usuario = ? AND id_evento = ?");
    ps.setInt(1, idUsuario);
    ps.setInt(2, idEvento);
    rs = ps.executeQuery();
    rs.next();

    if (rs.getInt("total") > 0) {
        mensaje = "Ya estás inscrita en este evento.";
        exito = false;
    } else {
        // Insertar inscripción
        ps = con.prepareStatement("INSERT INTO inscripciones (id_usuario, id_evento, fecha_inscripcion) VALUES (?, ?, NOW())");
        ps.setInt(1, idUsuario);
        ps.setInt(2, idEvento);
        ps.executeUpdate();

        mensaje = "¡Inscripción Exitosa!";
        exito = true;
    }

} catch (Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= exito ? "Inscripción Exitosa" : "Inscripción Existente" %></title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f3e5f5;
            text-align: center;
            padding: 40px;
        }
        h1, h2 {
            color: <%= exito ? "#EC407A" : "#E53935" %>;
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
        <h2><%= mensaje %></h2>
        <p><b>Evento:</b> <%= nombre %></p>
        <p><b>Fecha:</b> <%= fecha %></p>
        <p><b>Horario:</b> <%= horario %></p>
        <p><b>Lugar:</b> <%= lugar %></p>
        <a href="curso.jsp">Ver mis inscripciones</a>
        <a href="eventos.jsp">Regresar</a>
    </div>
</body>
</html>
