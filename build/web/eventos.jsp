<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Simposio de Ingeniería UACM - Eventos</title>

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #f3e5f5;
        margin: 0;
        padding: 0;
    }
    header {
        background-color: #EC407A;
        color: white;
        text-align: center;
        padding: 20px;
        position: relative;
    }
    header img { width: 80px; }
    h1 { display: inline-block; margin-left: 10px; }
    .top-buttons {
        position: absolute;
        top: 20px;
        right: 30px;
    }
    .top-buttons a {
        background: white;
        color: #EC407A;
        padding: 8px 14px;
        border-radius: 6px;
        text-decoration: none;
        margin-left: 10px;
        font-weight: bold;
    }
    .eventos-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
        padding: 40px;
        gap: 20px;
    }
    .evento {
        background: white;
        border-radius: 10px;
        box-shadow: 0 0 8px rgba(0,0,0,0.1);
        text-align: center;
        overflow: hidden;
    }
    .evento img {
        width: 100%;
        height: 200px;
        object-fit: cover;
    }
    .btn {
        background: #000;
        color: white;
        padding: 10px 20px;
        border-radius: 6px;
        margin-bottom: 15px;
        cursor: pointer;
        font-weight: bold;
    }
</style>

<script>
function inscribir(idEvento) {
    window.location = "inscribir.jsp?id_evento=" + idEvento;
}
</script>

</head>
<body>

<header>
    <img src="images/simposio.png">
    <h1>Simposio de Ingeniería UACM</h1>

    <div class="top-buttons">
        <a href="curso.jsp">Ver inscripciones</a>
        <a href="index.jsp">Regresar</a>
    </div>
</header>

<section class="eventos-container">

    <div class="evento">
        <img src="images/soldadura1.png">
        <h3>Taller de soldadura patrocinado por STEREM</h3>
        <p><b>Fecha:</b> 19 de noviembre</p>
        <p><b>Horario:</b> 2:00 pm - 4:00 pm</p>
        <p><b>Lugar:</b> Edificio A</p>
        <button class="btn" onclick="inscribir(2)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/protesis.2.png">
        <h3>Control de movimientos de prótesis</h3>
        <p><b>Fecha:</b> 21 de noviembre</p>
        <p><b>Horario:</b> 1:00 pm - 2:30 pm</p>
        <p><b>Lugar:</b> A-203</p>
        <button class="btn" onclick="inscribir(3)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/innovacion3.png">
        <h3>La ingeniería como motor de la innovación</h3>
        <p><b>Fecha:</b> 26 de noviembre</p>
        <p><b>Horario:</b> 4:00 pm - 5:00 pm</p>
        <p><b>Lugar:</b> A-301</p>
        <button class="btn" onclick="inscribir(4)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/influencer4.png">
        <h3>Redes sociales e influencers</h3>
        <p><b>Fecha:</b> 28 de noviembre</p>
        <p><b>Horario:</b> 4:00 pm - 5:00 pm</p>
        <p><b>Lugar:</b> B-111</p>
        <button class="btn" onclick="inscribir(5)">Inscribirse</button>
    </div>

</section>

<header>
    <img src="images/uacm.png">
    <h1>Talleres UACM</h1>
</header>

<section class="eventos-container">

    <div class="evento">
        <img src="images/gym1.png">
        <h3>LUREF UACM - Taller de Calistenia</h3>
        <p><b>Fecha:</b> 2 de diciembre</p>
        <p><b>Horario:</b> 1:00 pm - 2:40 pm</p>
        <p><b>Lugar:</b> Barras del GYM</p>
        <button class="btn" onclick="inscribir(1)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/brille2.png">
        <h3>Taller de Braille</h3>
        <p><b>Fecha:</b> 3 de diciembre</p>
        <p><b>Horario:</b> 10:00 am - 11:30 am</p>
        <p><b>Lugar:</b> Entre B y C</p>
        <button class="btn" onclick="inscribir(7)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/box3.png">
        <h3>Taller de Box</h3>
        <p><b>Fecha:</b> 5 de diciembre</p>
        <p><b>Horario:</b> 7:30 pm - 9:00 pm</p>
        <p><b>Lugar:</b> B-201</p>
        <button class="btn" onclick="inscribir(8)">Inscribirse</button>
    </div>

    <div class="evento">
        <img src="images/unas4.png">
        <h3>Taller de Uñas</h3>
        <p><b>Fecha:</b> 9 de noviembre</p>
        <p><b>Horario:</b> 3:00 pm - 5:00 pm</p>
        <p><b>Lugar:</b> A-101</p>
        <button class="btn" onclick="inscribir(9)">Inscribirse</button>
    </div>

</section>

</body>
</html>
