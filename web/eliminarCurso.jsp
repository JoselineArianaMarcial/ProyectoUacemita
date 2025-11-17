<%@ page import="java.sql.*" %>
<%
String idEventoStr = request.getParameter("id_evento");
if(idEventoStr != null){
    int idEvento = Integer.parseInt(idEventoStr);
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos","root","");
        PreparedStatement ps = con.prepareStatement("DELETE FROM eventos WHERE id_evento=?");
        ps.setInt(1, idEvento);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("info.jsp"); // vuelve al panel
    }catch(Exception e){
        out.println("Error: "+e.getMessage());
    }
}
%>
