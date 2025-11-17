<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    String correo = request.getParameter("correo");
    String contrasena = request.getParameter("contrasena");
    String rolSeleccionado = request.getParameter("rol"); // rol que el usuario eligió en el select

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.jdbc.Driver"); // driver antiguo MySQL
        con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos", "root", "");

        // Verifica correo y contraseña
        String sql = "SELECT * FROM usuarios WHERE correo=? AND contrasena=?";
        ps = con.prepareStatement(sql);
        ps.setString(1, correo);
        ps.setString(2, contrasena);

        rs = ps.executeQuery();

        if (rs.next()) {
            String tipoBD = rs.getString("tipo"); // alumno o administrador
            session.setAttribute("id_usuario", rs.getInt("id_usuario"));
            session.setAttribute("nombre", rs.getString("nombre"));
            session.setAttribute("tipo", tipoBD);

            // Verifica que el rol seleccionado coincida con el tipo en la BD
            if (rolSeleccionado.equalsIgnoreCase(tipoBD)) {
                if ("administrador".equalsIgnoreCase(tipoBD)) {
                    response.sendRedirect("info.jsp"); // admin
                } else {
                    response.sendRedirect("index.jsp"); // alumno
                }
            } else {
                out.println("<script>alert('El rol seleccionado no coincide con el usuario'); window.location='login.jsp';</script>");
            }
        } else {
            out.println("<script>alert('Credenciales incorrectas'); window.location='login.jsp';</script>");
        }

    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e){}
        try { if(ps != null) ps.close(); } catch(Exception e){}
        try { if(con != null) con.close(); } catch(Exception e){}
    }
%>
