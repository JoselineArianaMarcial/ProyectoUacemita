<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Evento</title>

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f3e5f5;  
            margin: 0;
            padding: 40px 0;
        }

        .form-container {
            width: 550px;
            margin: auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 5px 18px rgba(0,0,0,0.2);
            border-top: 10px solid #EC407A;
        }

        h2 {
            text-align: center;
            color: #EC407A;
            font-size: 28px;
            margin-bottom: 25px;
        }

        label {
            font-weight: 600;
            color: #4a4a4a;
            display: block;
            margin-top: 12px;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 10px;
            border: 2px solid #e0c2f7;
            font-size: 14px;
            outline: none;
            transition: .3s ease;
        }

        input:focus, textarea:focus {
            border-color: #EC407A;
            box-shadow: 0px 0px 5px rgba(236,64,122,0.5);
        }

        button {
            width: 100%;
            background: #EC407A;
            padding: 14px;
            margin-top: 25px;
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 18px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s ease;
        }

        button:hover {
            background: #d81b60;
        }
.btn-regresar {
    display: block;
    text-align: center;
    background: #9E9E9E;
    color: white;
    padding: 12px;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 600;
    text-decoration: none;
    margin-top: 15px;
    transition: 0.3s;
}

.btn-regresar:hover {
    background: #9E9E9E;
}

    </style>
</head>

<body>

<div class="form-container">
    <h2>Agregar Nuevo Evento</h2>

    <form action="guardarEvento.jsp" method="post">

        <label>Nombre del evento</label>
        <input type="text" name="nombre_evento" required>

        <label>Descripción</label>
        <textarea name="descripcion" rows="3" required></textarea>

        <label>Fecha</label>
        <input type="date" name="fecha" required>

        <label>Hora inicio</label>
        <input type="time" name="hora_inicio" required>

        <label>Hora fin</label>
        <input type="time" name="hora_fin" required>

        <label>Lugar</label>
        <input type="text" name="lugar" required>

        <label>Cupo máximo</label>
        <input type="number" name="cupo_maximo" required>

        <label>Nombre de la imagen (ej: evento1.jpg)</label>
        <input type="text" name="imagen" placeholder="evento1.jpg" required>

        <button type="submit">Guardar Evento</button>
        <a href="info.jsp" class="btn-regresar">Regresar</a>

    </form>
</div>

</body>
</html>

