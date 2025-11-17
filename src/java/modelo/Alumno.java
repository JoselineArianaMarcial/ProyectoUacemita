package modelo;

public class Alumno extends Usuario {
    private String matricula;

    public Alumno() {}

    public Alumno(String nombre, String correo, String contraseña, String matricula) {
        super(nombre, correo, contraseña);
        this.matricula = matricula;
    }

    public String getMatricula() { return matricula; }
    public void setMatricula(String matricula) { this.matricula = matricula; }
}
