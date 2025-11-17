<%@ page import="java.sql.*" %>
<%
String nombre = request.getParameter("nombre");
String correo = request.getParameter("correo");
String matricula = request.getParameter("matricula");
String contrasena = request.getParameter("contrasena");
String tipo = request.getParameter("tipo");

Class.forName("com.mysql.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos", "root", "");

PreparedStatement ps = con.prepareStatement("INSERT INTO usuarios (nombre, correo, matricula, contrasena, tipo) VALUES (?, ?, ?, ?, ?)");
ps.setString(1, nombre);
ps.setString(2, correo);
ps.setString(3, matricula);
ps.setString(4, contrasena);
ps.setString(5, tipo);

int r = ps.executeUpdate();
if (r > 0) {
    out.println("<script>alert('Registro exitoso');window.location='login.jsp';</script>");
} else {
    out.println("<script>alert('Error al registrar');window.location='registro.jsp';</script>");
}
con.close();
%>
