package modelo;

import controlador.Conexion;
import java.sql.*;
import java.util.*;

public class EventoDAO {
    Conexion conexion = new Conexion();

    public boolean agregar(Evento e) {
        String sql = "INSERT INTO evento(nombre, fecha, lugar, cupo) VALUES (?, ?, ?, ?)";
        try (Connection con = conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getNombre());
            ps.setDate(2, new java.sql.Date(e.getFecha().getTime()));
            ps.setString(3, e.getLugar());
            ps.setInt(4, e.getCupo());
            ps.executeUpdate();
            return true;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public List<Evento> listar() {
        List<Evento> lista = new ArrayList<>();
        String sql = "SELECT * FROM evento";
        try (Connection con = conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Evento e = new Evento();
                e.setIdEvento(rs.getInt("idEvento"));
                e.setNombre(rs.getString("nombre"));
                e.setFecha(rs.getDate("fecha"));
                e.setLugar(rs.getString("lugar"));
                e.setCupo(rs.getInt("cupo"));
                lista.add(e);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return lista;
    }
}
