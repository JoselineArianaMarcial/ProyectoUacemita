<%@ page import="java.sql.*" %>
<%
String idInscripcionStr = request.getParameter("id_inscripcion");
if(idInscripcionStr != null){
    int idInscripcion = Integer.parseInt(idInscripcionStr);
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos","root","");
        PreparedStatement ps = con.prepareStatement("DELETE FROM inscripciones WHERE id_inscripcion=?");
        ps.setInt(1, idInscripcion);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("info.jsp"); // vuelve al panel de info
    }catch(Exception e){
        out.println("Error: "+e.getMessage());
    }
}
%>
