<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión - UacemitaEventos</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('images/login.gif') no-repeat center center fixed;
            background-size: 750px;
            background-color: #f3e5f5;
            color: #333;
            text-align: center;
            padding-top: 100px;
        }
        form {
            background: rgba(0,0,0,0.6);
            padding: 30px;
            border-radius: 10px;
            width: 320px;
            margin: auto;
        }
        form h2 { color: white; }
        input, select, button {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: none;
            border-radius: 5px;
        }
        input { color: #333; }
        button {
            background: #EC407A;
            color: white;
            cursor: pointer;
        }
        button:hover { background: #000000; }
        p { color: white; }
        a { color: #F8BBD0; text-decoration: none; font-weight: bold; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <form action="validarLogin.jsp" method="post">
        <h2>Iniciar Sesión</h2>
        <input type="text" name="correo" placeholder="Correo electrónico" required>
        <input type="password" name="contrasena" placeholder="Contraseña" required>
        <select name="rol" required>
            <option value="">Selecciona tu rol</option>
            <option value="alumno">Alumno</option>
            <option value="administrador">Administrador</option>
        </select>
        <button type="submit">Entrar</button>
        <p>¿No tienes cuenta? <a href="registro.jsp">Regístrate aquí</a></p>
    </form>
</body>
</html>
