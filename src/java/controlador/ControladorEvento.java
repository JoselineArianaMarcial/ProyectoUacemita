package controlador;

import java.util.List;
import modelo.Evento;
import modelo.EventoDAO;

public class ControladorEvento {
    private EventoDAO dao = new EventoDAO();

    public boolean agregarEvento(Evento e) {
        return dao.agregar(e);
    }

    public List<Evento> mostrarEventos() {
        return dao.listar();
    }
}
