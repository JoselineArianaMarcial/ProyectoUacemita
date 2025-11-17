package controlador;


import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/eliminarInscripcion")
public class EliminarInscripcion extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("idInscripcion");

        if (idStr == null) {
            response.sendRedirect("curso.jsp?error=sinID");
            return;
        }

        int idInscripcion = Integer.parseInt(idStr);

        try {
            Conexion con = new Conexion();
            Connection cn = con.getConnection();

            PreparedStatement ps = cn.prepareStatement(
                "DELETE FROM inscripciones WHERE id = ?"
            );

            ps.setInt(1, idInscripcion);
            ps.executeUpdate();

            response.sendRedirect("curso.jsp?mensaje=eliminado");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("curso.jsp?error=BD");
        }
    }
}
