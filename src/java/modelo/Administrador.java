package modelo;

public class Administrador extends Usuario {
    private String departamento;

    public Administrador() {}

    public Administrador(String nombre, String correo, String contraseña, String departamento) {
        super(nombre, correo, contraseña);
        this.departamento = departamento;
    }

    public String getDepartamento() { return departamento; }
    public void setDepartamento(String departamento) { this.departamento = departamento; }
}
