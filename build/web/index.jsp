<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Uacemita Eventos</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
        <style>
            body {
                margin: 0;
                font-family: 'Poppins', sans-serif;
                background-color:#f3e5f5; /* azul claro */
                color: #333;
            }

            /* 🔹 Encabezado superior */
            header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                background-color: #EC407A;
                padding: 15px 80px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            }

            header h1 {
                color: white;
                font-size: 1.8em;
                margin: 0;
            }

            nav a {
                color: white;
                text-decoration: none;
                margin-left: 25px;
                font-weight: 600;
                transition: color 0.3s ease;
            }

            nav a:hover {
                color: #bbdefb;
            }

            /* 🔹 Contenedor principal */
            .main-container {
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 40px 100px;
                margin-top: -11px;
            }

            .text-section {
                flex: 1;
                padding-right: 40px;
                transform: translateX(80px);
            }

            .text-section h1 {
                font-size: 2.8em;
                color: #1565c0;
            }

            .text-section h2 {
                color: #1e88e5;
                margin-bottom: 10px;
            }

            .text-section p {
                font-size: 1.1em;
                line-height: 1.6;
                color: #555;
            }

            .btn-ver {
                display: inline-block;
                margin-top: 20px;
                background-color: #000000;
                color: white;
                padding: 12px 24px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: bold;
                transition: background-color 0.3s ease;
            }

            .btn-ver:hover {
                background-color:  #EC407A;
            }

            /* 🔹 Imagen lateral */
            .image-section {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
                margin-top: -20px;
            }

            .image-section img {
                width: 100%;
                max-width: 750px;
                height: auto;
                border-radius: 0;
                box-shadow: none;
                object-fit: contain;
                margin-left: 160px;

                /* 🔸 Animación al pasar el mouse */
                transition: transform 0.4s ease;
            }

            /* 🔸 Efecto hover: la imagen se mueve un poco hacia arriba */
            .image-section img:hover {
                transform: translateY(-15px) scale(1.03);
            }
        </style>
    </head>

    <body>
        <!-- 🔹 Barra superior -->
        <header>
            <h1>Uacemita Eventos</h1>
            <nav>
                <a href="index.jsp">Inicio</a>
                <a href="eventos.jsp">Eventos</a>
                  <a href="chatbot.jsp">Bienestar</a> 
                <a href="logout.jsp">Cerrar sesión</a>
                
            </nav>
        </header>

        <!-- 🔹 Contenido principal -->
        <div class="main-container">
            <div class="text-section">
                <h1> <span style="color:#424242">Uacemita Eventos</span></h1>
                <p><hr><b>
                    Explora y participa en los mejores talleres y actividades de la UACM.
                    Aquí podrás descubrir nuevas experiencias, aprender y compartir con otros estudiantes.
               <hr/> </p><b/>
                <a href="eventos.jsp" class="btn-ver">Ver eventos disponibles</a>
            </div>

            <div class="image-section">
                <img src="images/ajolote.jpg" alt="Eventos UACM">
            </div>
        </div>
    </body>
</html>
