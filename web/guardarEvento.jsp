<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    request.setCharacterEncoding("UTF-8");

    String nombre = request.getParameter("nombre_evento");
    String descripcion = request.getParameter("descripcion");
    String fecha = request.getParameter("fecha");
    String horaInicio = request.getParameter("hora_inicio");
    String horaFin = request.getParameter("hora_fin");
    String lugar = request.getParameter("lugar");
    String cupoMax = request.getParameter("cupo_maximo");
    String imagen = request.getParameter("imagen");

    // Validación
    if(nombre == null || descripcion == null || fecha == null ||
       horaInicio == null || horaFin == null || lugar == null ||
       cupoMax == null || imagen == null ||
       nombre.equals("") || descripcion.equals("") ||
       fecha.equals("") || horaInicio.equals("") ||
       horaFin.equals("") || lugar.equals("") ||
       cupoMax.equals("") || imagen.equals("")) {

        out.println("<h3 style='color:red; text-align:center;'>Error: Todos los campos son obligatorios</h3>");
        return;
    }

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost/uacemitaeventos", "root", ""
        );

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO eventos (nombre_evento, descripcion, fecha, hora_inicio, hora_fin, lugar, cupo_maximo, imagen) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
        );

        ps.setString(1, nombre);
        ps.setString(2, descripcion);
        ps.setString(3, fecha);
        ps.setString(4, horaInicio);
        ps.setString(5, horaFin);
        ps.setString(6, lugar);
        ps.setInt(7, Integer.parseInt(cupoMax));
        ps.setString(8, imagen);

        ps.executeUpdate();

        con.close();

        out.println("<h2 style='color:pink; text-align:center;'>Evento guardado correctamente</h2>");
        out.println("<meta http-equiv='refresh' content='2; URL=info.jsp'>");

    } catch(Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>
