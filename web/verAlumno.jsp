<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
String idUsuarioStr = request.getParameter("id_usuario");
if(idUsuarioStr == null){
    response.sendRedirect("info.jsp");
    return;
}
int idUsuario = Integer.parseInt(idUsuarioStr);
String nombre="", correo="", matricula="", tipo="";
try{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos","root","");
    PreparedStatement ps = con.prepareStatement("SELECT nombre, correo, matricula, tipo FROM usuarios WHERE id_usuario=?");
    ps.setInt(1, idUsuario);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        nombre = rs.getString("nombre");
        correo = rs.getString("correo");
        matricula = rs.getString("matricula");
        tipo = rs.getString("tipo");
    }
    rs.close();
    ps.close();
    con.close();
}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: "+e.getMessage()+"</h3>");
}
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Información del Alumno</title>
<style>
    body {
        font-family: Poppins, sans-serif;
        background: #f3f3f3;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .info-box {
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 12px rgba(0,0,0,0.2);
        width: 400px;
        text-align: left;
    }
    h2 {
        color: #EC407A;
        text-align: center;
        margin-bottom: 20px;
    }
    p {
        font-size: 16px;
        margin: 8px 0;
    }
    .btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        background: #EC407A;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        text-align: center;
        font-weight: bold;
    }
    .btn:hover {
        background: #D81B60;
    }
</style>
</head>
<body>

<div class="info-box">
    <h2>Información del Alumno</h2>
    <p><b>Nombre:</b> <%= nombre %></p>
    <p><b>Correo:</b> <%= correo %></p>
    <p><b>Matrícula:</b> <%= matricula %></p>
    <p><b>Tipo:</b> <%= tipo %></p>

    <a href="info.jsp" class="btn">Volver al panel</a>
</div>

</body>
</html>
