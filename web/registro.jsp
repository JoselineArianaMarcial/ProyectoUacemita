<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro - UacemitaEventos</title>
    <style>
        body { 
            background-color: #f3e5f5;
            font-family: Poppins, sans-serif; 
            text-align: center; 
        }
        form { 
            background: white; 
            padding: 30px; 
            border-radius: 10px; 
            display: inline-block; 
            margin-top: 80px; 
        }
        input, select { 
            padding: 10px; 
            margin: 10px; 
            width: 90%; 
            border: 1px solid #ccc; 
            border-radius: 5px; 
        }
        .btn {
            padding: 8px 0;
            margin: 10px 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            width: 120px; /* mismo ancho para ambos */
        }
        .btn-registrar { 
            background:  #EC407A;
            color: white; 
        }
        .btn-registrar:hover { 
            background:  #000000; 
        }
        .btn-pink { 
            background: #EC407A; 
            color: white; 
        }
        .btn-pink:hover { 
            background: #000000; 
        }
        .botones {
            display: flex;
            justify-content: center;
            gap: 10px; /* espacio entre los botones */
        }
    </style>
</head>
<body>
    <form action="guardarUsuario.jsp" method="post">
        <h2>Crear cuenta</h2>
        <input type="text" name="nombre" placeholder="Nombre completo" required>
        <input type="text" name="correo" placeholder="Correo electrónico" required>
        <input type="text" name="matricula" placeholder="Matrícula (si eres alumno)">
        <input type="password" name="contrasena" placeholder="Contraseña" required>
        <select name="tipo" required>
            <option value="alumno">Alumno</option>
            <option value="administrador">Administrador</option>
        </select>
        <div class="botones">
            <button type="submit" class="btn btn-registrar">Registrarme</button>
            <button type="button" class="btn btn-pink" onclick="window.location.href='login.jsp'">Regresar</button>
        </div>
    </form>
</body>
</html>
