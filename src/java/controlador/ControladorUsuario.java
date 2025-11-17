package controlador;

import modelo.Usuario;
import modelo.UsuarioDAO;

public class ControladorUsuario {
    private UsuarioDAO dao = new UsuarioDAO();

    public boolean registrarUsuario(Usuario u) {
        return dao.registrar(u);
    }

    public Usuario iniciarSesion(String correo, String contraseña) {
        return dao.iniciarSesion(correo, contraseña);
    }
}
