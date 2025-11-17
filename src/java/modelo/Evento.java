package modelo;

import java.util.Date;

public class Evento {
    private int idEvento;
    private String nombre;
    private Date fecha;
    private String lugar;
    private int cupo;

    public Evento() {}

    public Evento(String nombre, Date fecha, String lugar, int cupo) {
        this.nombre = nombre;
        this.fecha = fecha;
        this.lugar = lugar;
        this.cupo = cupo;
    }

    public int getIdEvento() { return idEvento; }
    public void setIdEvento(int idEvento) { this.idEvento = idEvento; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public Date getFecha() { return fecha; }
    public void setFecha(Date fecha) { this.fecha = fecha; }

    public String getLugar() { return lugar; }
    public void setLugar(String lugar) { this.lugar = lugar; }

    public int getCupo() { return cupo; }
    public void setCupo(int cupo) { this.cupo = cupo; }
}
