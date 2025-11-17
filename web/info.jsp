<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
if (session.getAttribute("id_usuario") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Información de Cursos y Alumnos - UacemitaEventos</title>
<style>
   body {
    font-family: Poppins, sans-serif;
    background: #f3e5f5;
    padding: 20px;
}

h1 {
    text-align: center;
    color: #333;
    margin-bottom: 30px;
}

table {
    border-collapse: collapse;
    width: 100%;
    margin-bottom: 40px;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 0 8px rgba(0,0,0,0.1);
}

th, td {
    padding: 10px;
    border-bottom: 1px solid #ccc;
    text-align: left;
}

th {
    background:  #EC407A;
    color: white;
}

tr:hover { background: #f1f1f1; }

/* Botones */
.btn {
    padding: 5px 10px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
}

.btn-delete {
    background: #000000;
    color: white;
}

.btn-delete:hover { background: #EC407A; }

.btn-info {
    background: #2196F3;
    color: white;
}

.btn-info:hover { background: #64B5F6; }

/* --- HEADER CORREGIDO --- */
.header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    background: #fff;
    padding: 10px 20px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    z-index: 1000;

    display: flex;
    justify-content: space-between; /* separa titulo / botones */
    align-items: center;            /* centra verticalmente */
}

/* Contenedor de botones */
.botones-header {
    display: flex;
    gap: 15px;  /* separa bien los botones */
    margin-right: 100px;
}

/* Botón Inscribir */
.btn-inscribir {
    background: #EC407A;
    color: white;
    padding: 8px 15px;
    border-radius: 5px;
    border: none;
    cursor: pointer;
}

.btn-inscribir:hover {
    background: #45a049;
}

/* Botón Cerrar Sesión */
.btn-logout {
    background: #EC407A;
    color: white;
    padding: 8px 15px;
    border-radius: 5px;
    border: none;
    cursor: pointer;
}

/* Espacio para el header fijo */
.container {
    padding-top: 90px;
}
 /* espacio para header */
    .btn-inscribir {
    background: #EC407A; /* Verde */
    color: white;
    padding: 8px 15px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
}

.btn-inscribir:hover {
    background: #EC407A;
}

.botones-header {
    display: flex;
    gap: 10px;
     gap: 10px; 
}

</style>

<script>
function confirmarEliminacion(form) {
    if(confirm("¿Seguro que desea eliminar?")) {
        form.submit(); // envía el formulario si confirma
    }
}
</script>

</head>
<body>

<!-- Header con Cerrar Sesión -->
<div class="header">
    <h2>Panel de Información</h2>

    <div class="botones-header">
        <form action="agregar.jsp" method="get" style="display:inline;">
            <button type="submit" class="btn-inscribir">Inscribir</button>
        </form>

        <form action="cerrarSesion.jsp" method="post" style="display:inline;">
            <button type="submit" class="btn-logout">Cerrar Sesión</button>
        </form>
    </div>
</div>


<div class="container">

<!-- Cursos Disponibles -->
<div class="section">
    <h2>Cursos Disponibles</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Nombre del Curso</th>
            <th>Fecha</th>
            <th>Horario</th>
            <th>Lugar</th>
            <th>Acciones</th>
        </tr>
        <%
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos", "root", "");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM eventos");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id_evento") %></td>
            <td><%= rs.getString("nombre_evento") %></td>
            <td><%= rs.getString("fecha") %></td>
            <td><%= rs.getString("hora_inicio") %> - <%= rs.getString("hora_fin") %></td>
            <td><%= rs.getString("lugar") %></td>
            <td>
                <form action="eliminarCurso.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="id_evento" value="<%= rs.getInt("id_evento") %>">
                    <button type="button" class="btn btn-delete" onclick="confirmarEliminacion(this.form)">Eliminar</button>
                </form>
            </td>
        </tr>
        <%
            }
            rs.close();
            ps.close();
            con.close();
        } catch(Exception e) {
            out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
        }
        %>
    </table>
</div>

<!-- Alumnos Inscritos -->
<div class="section">
    <h2>Alumnos Inscritos</h2>
    <table>
        <tr>
            <th>ID Inscripción</th>
            <th>Alumno</th>
            <th>Correo</th>
            <th>Curso</th>
            <th>Fecha de Inscripción</th>
            <th>Acciones</th>
        </tr>
        <%
        try {
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost/uacemitaeventos", "root", "");
            PreparedStatement ps = con.prepareStatement(
                "SELECT i.id_inscripcion, u.id_usuario, u.nombre AS alumno, u.correo, e.nombre_evento AS curso, i.fecha_inscripcion " +
                "FROM inscripciones i " +
                "JOIN usuarios u ON i.id_usuario = u.id_usuario " +
                "JOIN eventos e ON i.id_evento = e.id_evento"
            );
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id_inscripcion") %></td>
            <td><%= rs.getString("alumno") %></td>
            <td><%= rs.getString("correo") %></td>
            <td><%= rs.getString("curso") %></td>
            <td><%= rs.getString("fecha_inscripcion") %></td>
            <td>
                <form action="eliminarInscripcionAdmin.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="id_inscripcion" value="<%= rs.getInt("id_inscripcion") %>">
                    <button type="button" class="btn btn-delete" onclick="confirmarEliminacion(this.form)">Eliminar</button>
                </form>
                <form action="verAlumno.jsp" method="get" style="display:inline;">
                    <input type="hidden" name="id_usuario" value="<%= rs.getInt("id_usuario") %>">
                    <button type="submit" class="btn btn-info">Ver Info</button>
                </form>
            </td>
        </tr>
        <%
            }
            rs.close();
            ps.close();
            con.close();
        } catch(Exception e) {
            out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
        }
        %>
    </table>
</div>

</div>
</body>
</html>
