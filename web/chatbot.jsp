<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
    // Verificar sesión
    if (session.getAttribute("id_usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int idUsuario = (Integer) session.getAttribute("id_usuario");
    String nombreUsuario = (String) session.getAttribute("nombre_usuario");
    
    // Obtener talleres del usuario desde la base de datos
    List talleresUsuarioIds = new ArrayList();
    
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost/uacemitaeventos",
            "root", ""
        );

        ps = con.prepareStatement(
            "SELECT e.id_evento, e.nombre_evento AS nombre, e.fecha, e.hora_inicio, e.hora_fin, e.lugar " +
            "FROM inscripciones i INNER JOIN eventos e ON i.id_evento = e.id_evento " +
            "WHERE i.id_usuario = ?"
        );
        ps.setInt(1, idUsuario);
        rs = ps.executeQuery();
        
        while (rs.next()) {
            talleresUsuarioIds.add(rs.getInt("id_evento"));
        }
        
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Bienestar Uacemita</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <style>
            body {
                margin: 0;
                font-family: 'Poppins', sans-serif;
                background-color: #f3e5f5;
                color: #333;
            }

            header {
                background-color: #EC407A;
                padding: 20px 60px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 6px rgba(0,0,0,0.15);
            }

            header h2 {
                color: white;
                margin: 0;
                font-size: 16px;
            }

            .user-info {
                color: white;
                font-weight: bold;
                margin-right: 20px;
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

            .main-container {
                display: flex;
                align-items: flex-start;
                justify-content: space-between;
                padding: 40px 100px;
            }

            .text-section {
                flex: 1;
                padding-right: 40px;
            }

            .text-section h1 {
                font-size: 18px;
                color: #1565c0;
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
                background-color: #EC407A;
            }

            .images-container {
                flex: 1;
                display: flex;
                flex-direction: column;
                align-items: center;
            }

            .image-top {
                margin-bottom: 20px;
            }

            .image-bottom {
                margin-top: 0;
            }

            .images-container img {
                width: 100%;
                max-width: 500px;
                height: auto;
                object-fit: contain;
                transition: transform 0.4s ease;
            }

            .images-container img:hover {
                transform: translateY(-15px) scale(1.03);
            }

            .cuadro-info {
                background: white;
                padding: 25px;
                border-radius: 12px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.15);
                margin-bottom: 25px;
                border-left: 6px solid #EC407A;
            }

            .chatbot-section {
                margin: 40px 100px;
                background: white;
                border-radius: 15px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                overflow: hidden;
            }

            .chat-header {
                background: #EC407A;
                color: white;
                padding: 20px;
                text-align: center;
            }

            .chat-messages {
                height: 200px; /*chat tam*/
                overflow-y: auto;
                padding: 20px;
                background: #fafafa;
                display: flex;
                flex-direction: column;
            }

            .message {
                margin-bottom: 15px;
                padding: 12px 18px;
                border-radius: 20px;
                max-width: 70%;
                word-wrap: break-word;
            }

            .bot-message {
                background: #E3F2FD;
                border-bottom-left-radius: 5px;
                align-self: flex-start;
            }

            .user-message {
                background: #EC407A;
                color: white;
                border-bottom-right-radius: 5px;
                align-self: flex-end;
                margin-left: auto;
            }

            .chat-input {
                display: flex;
                padding: 20px;
                background: white;
                border-top: 1px solid #eee;
            }

            .chat-input input {
                flex: 1;
                padding: 12px;
                border: 1px solid #ddd;
                border-radius: 25px;
                margin-right: 10px;
                font-family: 'Poppins', sans-serif;
            }

            .chat-input button {
                background: #EC407A;
                color: white;
                border: none;
                padding: 12px 25px;
                border-radius: 25px;
                cursor: pointer;
                font-family: 'Poppins', sans-serif;
                transition: background-color 0.3s ease;
            }

            .chat-input button:hover {
                background: #D81B60;
            }

            .recommendation-card {
                background: white;
                border: 2px solid #EC407A;
                border-radius: 10px;
                padding: 15px;
                margin: 10px 0;
                transition: background-color 0.3s ease;
            }

            .recommendation-card:hover {
                background: #FFF3E0;
            }

            .btn-inscribir {
                background: #4CAF50;
                color: white;
                border: none;
                padding: 8px 15px;
                border-radius: 5px;
                cursor: pointer;
                margin-top: 10px;
                font-family: 'Poppins', sans-serif;
                transition: background-color 0.3s ease;
            }

            .btn-inscribir:hover {
                background: #45a049;
            }

            .btn-inscribir.inscrito {
                background: #45a049;
                cursor: not-allowed;
            }

            .support-message {
                background: #FFF9C4 !important;
                border: 1px solid #FFD54F;
            }
            
            .taller-inscrito {
                background: #E8F5E8 !important;
                border: 1px solid #4CAF50;
            }

            .quick-actions {
                display: flex;
                gap: 10px;
                margin-top: 15px;
                flex-wrap: wrap;
                padding: 0 20px 20px 20px;
                background: white;
            }

            .quick-btn {
                background: white;
                border: 1px solid #EC407A;
                padding: 8px 15px;
                border-radius: 20px;
                cursor: pointer;
                font-size: 12px;
                color: #EC407A;
                transition: all 0.3s ease;
                font-family: 'Poppins', sans-serif;
            }

            .quick-btn:hover {
                background: #EC407A;
                color: white;
            }

            .taller-imagen {
                width: 80px;
                height: 60px;
                object-fit: cover;
                border-radius: 6px;
                margin-right: 15px;
            }

            .taller-content {
                display: flex;
                align-items: flex-start;
                gap: 15px;
            }

            .taller-info {
                flex: 1;
            }
        </style>
    </head>

    <body>

        <header>
            <h2>Bienestar Uacemita</h2>
            <div style="display: flex; align-items: center;">
                <span class="user-info"> <%= nombreUsuario != null ? nombreUsuario : "" %></span>
                <nav>
                    <a href="index.jsp">Inicio</a>
                    <a href="eventos.jsp">Eventos</a>
                    <a href="chatbot.jsp">Bienestar</a>
                   
                    <a href="logout.jsp">Cerrar sesión</a>
                </nav>
            </div>
        </header>

        <div class="main-container">

            <div class="text-section">
                <div class="cuadro-info">
                   <h1><span style="color:#424242;">¿Por qué son importantes los talleres? </span></h1> 
                    
                    Los talleres ofrecen apoyo académico, emocional y social. Ayudan a los estudiantes a desarrollar habilidades,
                    resolver dudas, reforzar conocimientos y sentirse acompañados durante su proceso educativo.<br><br>

                    Además, fortalecen la motivación y disminuyen el riesgo de deserción.<br><br>

                    <b> ¿Por qué es importante evitar la deserción escolar?</b><br><br>

                    La deserción escolar afecta no solo tu formación académica, sino también tus oportunidades laborales
                    y crecimiento personal. Continuar estudiando te da herramientas para enfrentar mejor el futuro.<br><br>

                    <i>Recuerda: cada paso que das en tus estudios es una inversión en ti mismo/a.</i><br><br>

                    <b> Estadísticas sobre deserción</b><br><br>

                    -Falta de motivación<br>
                    - Problemas emocionales<br>
                    - Falta de apoyo académico<br>
                    - Estrés y mala organización del tiempo<br>
                </div>

                <a href="eventos.jsp" class="btn-ver">Ver eventos disponibles</a>
            </div>

            <!-- CONTENEDOR PARA AMBAS IMÁGENES APILADAS -->
            <div class="images-container">
                <!-- Gráfica circular arriba -->
                <div class="image-top">
                    <img src="images/g1.png" alt="Gráficas circulares">
                </div>
                
                <!-- Gráfica de barras abajo -->
                <div class="image-bottom">
                    <img src="images/bar2.gif" alt="Gráfica de barras">
                </div>
            </div>

        </div>

        <!-- 🔹 CHATBOT INTEGRADO DESPUÉS DE LAS GRÁFICAS -->
        <div class="chatbot-section">
            <div class="chat-header">
                <h3> Asistente Virtual de Bienestar</h3>
                <p>Te ayudo con talleres y apoyo emocional</p>
                 
            </div>

            <div class="chat-messages" id="chatMessages">
                <div class="message bot-message">
                    ¡Hola! Soy tu asistente virtual. Puedo ayudarte con:<br>
                    • Recomendaciones de talleres <br>
                    • Apoyo emocional <br>
                    • Información sobre tus inscripciones <br>
                    ¿En qué puedo ayudarte hoy?
                </div>
            </div>

            <div class="chat-input">
                <input type="text" id="userInput" placeholder="Escribe tu mensaje aquí...">
                <button onclick="sendMessage()">Enviar</button>
            </div>

            <div class="quick-actions">
                <div class="quick-btn" onclick="quickAction('Recomiéndame talleres')">-Talleres Recomendados</div>
                <div class="quick-btn" onclick="quickAction('Ver todos los talleres')">- Todos los Talleres</div>
                <div class="quick-btn" onclick="quickAction('Necesito motivación')">-Apoyo Emocional</div>
                <div class="quick-btn" onclick="quickAction('Mis talleres inscritos')">- Mis Inscripciones</div>
            </div>
        </div>

        <script>
            // ============================================
            //  TALLERES CON IMÁGENES
            // ============================================

            var talleres = [
                { 
                    id: 1, 
                    nombre: "LUREF UACM - Taller de Calistenia", 
                    imagen: "images/gym1.png",
                    fecha: "2 de diciembre", 
                    horario: "1:00 pm - 2:40 pm", 
                    lugar: "Barras del GYM" 
                },
                { 
                    id: 2, 
                    nombre: "Taller de soldadura patrocinado por STEREM", 
                    imagen: "images/soldadura1.png",
                    fecha: "19 de noviembre", 
                    horario: "2:00 pm - 4:00 pm", 
                    lugar: "Edificio A" 
                },
                { 
                    id: 3, 
                    nombre: "Control de movimientos de prótesis", 
                    imagen: "images/protesis.2.png",
                    fecha: "21 de noviembre", 
                    horario: "1:00 pm - 2:30 pm", 
                    lugar: "A-203" 
                },
                { 
                    id: 4, 
                    nombre: "La ingeniería como motor de la innovación", 
                    imagen: "images/innovacion3.png",
                    fecha: "26 de noviembre", 
                    horario: "4:00 pm - 5:00 pm", 
                    lugar: "A-301" 
                },
                { 
                    id: 5, 
                    nombre: "Redes sociales e influencers", 
                    imagen: "images/influencer4.png",
                    fecha: "28 de noviembre", 
                    horario: "4:00 pm - 5:00 pm", 
                    lugar: "B-111" 
                },
                { 
                    id: 7, 
                    nombre: "Taller de Braille", 
                    imagen: "images/brille2.png",
                    fecha: "3 de diciembre", 
                    horario: "10:00 am - 11:30 am", 
                    lugar: "Entre B y C" 
                },
                { 
                    id: 8, 
                    nombre: "Taller de Box", 
                    imagen: "images/box3.png",
                    fecha: "5 de diciembre", 
                    horario: "7:30 pm - 9:00 pm", 
                    lugar: "B-201" 
                },
                { 
                    id: 9, 
                    nombre: "Taller de Uñas", 
                    imagen: "images/unas4.png",
                    fecha: "9 de noviembre", 
                    horario: "3:00 pm - 5:00 pm", 
                    lugar: "A-101" 
                }
            ];

            // Talleres del usuario desde JSP
            var talleresUsuario = [<%
                for(int i = 0; i < talleresUsuarioIds.size(); i++) {
                    out.print(talleresUsuarioIds.get(i));
                    if(i < talleresUsuarioIds.size() - 1) out.print(",");
                }
            %>];

            // ============================================
            //  CHATBOT MEJORADO
            // ============================================

            function sendMessage() {
                var box = document.getElementById("userInput");
                var msg = box.value.trim();
                if (msg === "") return;

                addMessage(msg, "user");
                box.value = "";

                setTimeout(function() { processMessage(msg); }, 800);
            }

            function quickAction(action) {
                document.getElementById("userInput").value = action;
                sendMessage();
            }

            function addMessage(text, type) {
                var area = document.getElementById("chatMessages");
                var div = document.createElement("div");
                div.className = "message " + (type === "user" ? "user-message" : "bot-message");
                div.textContent = text;

                area.appendChild(div);
                area.scrollTop = area.scrollHeight;
            }

            function processMessage(msg) {
                var m = msg.toLowerCase();

                // 🔹 APOYO EMOCIONAL
                if (m.indexOf("motivación") !== -1 || m.indexOf("motivar") !== -1 || m.indexOf("desanimado") !== -1 || 
                    m.indexOf("desmotivado") !== -1 || m.indexOf("no tengo ganas") !== -1) {
                    addMessage("No te rindas. Vas más lejos de lo que crees. Un día a la vez. Cada pequeño paso cuenta y estás avanzando más de lo que imaginas.", "bot");
                } 
                else if (m.indexOf("estrés") !== -1 || m.indexOf("estres") !== -1 || m.indexOf("ansiedad") !== -1 || m.indexOf("nervioso") !== -1 || 
                         m.indexOf("estresado") !== -1 || m.indexOf("finales") !== -1 || m.indexOf("exámenes") !== -1) {
                    addMessage(" Respira profundo. Te recomiendo hablar con un orientador o realizar actividades relajantes. El taller de calistenia podría ayudarte a liberar tensiones.", "bot");
                } 
                else if (m.indexOf("triste") !== -1 || m.indexOf("deprimido") !== -1 || m.indexOf("mal") !== -1 || 
                         m.indexOf("tristeza") !== -1 || m.indexOf("dejar la escuela") !== -1 || m.indexOf("abandonar") !== -1) {
                    addMessage("Recuerda por qué empezaste esa motivación inicial sigue en ti.Eres más fuerte de lo que imaginas Te recomiendo participar en talleres grupales para conectar con otros estudiantes. No estás solo/a.", "bot");
                } 
                else if (m.indexOf("deserción") !== -1 || m.indexOf("abandonar") !== -1 || m.indexOf("dejar") !== -1 || 
                         m.indexOf("no quiero venir") !== -1 || m.indexOf("rendirme") !== -1) {
                    addMessage(" Lo más importante es pedir ayuda, mantenerte motivado y participar en actividades que te inspiren. No estás solo/a en este proceso.", "bot");
                }
                
                // 🔹 TALLERES Y RECOMENDACIONES
                else if (m.indexOf("recomendar") !== -1 || m.indexOf("sugerir") !== -1 || 
                         m.indexOf("recomiendame") !== -1 || m.indexOf("recomiéndame") !== -1 ||
                         m === "recomendaciones de talleres") {
                    recomendarTalleres();
                } 
                else if ((m.indexOf("todos") !== -1 && m.indexOf("talleres") !== -1) || 
                         m === "ver todos los talleres" || m.indexOf("talleres disponibles") !== -1) {
                    mostrarTodosTalleres();
                } 
                else if ((m.indexOf("mis") !== -1 && (m.indexOf("talleres") !== -1 || m.indexOf("inscripciones") !== -1)) || 
                         m === "mis talleres" || m.indexOf("inscrito") !== -1) {
                    mostrarTalleresUsuario();
                } 
                else if (m.indexOf("taller") !== -1 || m.indexOf("evento") !== -1 || m.indexOf("actividad") !== -1 ||
                         m.indexOf("dónde encuentro") !== -1 || m.indexOf("donde encuentro") !== -1) {
                    addMessage(" Puedes consultar todos los talleres en la sección 'Eventos'. ¿Te gustaría que te muestre algunos ahora mismo? Escribe 'ver todos los talleres'", "bot");
                }
                
                // 🔹 SALUDOS Y AGRADECIMIENTOS
                else if (m.indexOf("hola") !== -1 || m.indexOf("hi") !== -1 || m.indexOf("buenas") !== -1 ||
                         m.indexOf("qué tal") !== -1 || m.indexOf("que tal") !== -1) {
                    addMessage("¡Hola! ¿En qué puedo ayudarte hoy? Puedo recomendarte talleres o brindarte apoyo emocional 💛", "bot");
                } 
                else if (m.indexOf("gracias") !== -1 || m.indexOf("thanks") !== -1 || m.indexOf("thank you") !== -1) {
                    addMessage("¡De nada! Estoy aquí para ayudarte cuando me necesites ", "bot");
                }
                
                // 🔹 APOYO EMOCIONAL GENERAL
                else if (m.indexOf("apoyo emocional") !== -1 || m.indexOf("ayuda emocional") !== -1 ||
                         m.indexOf("consejo") !== -1 || m.indexOf("problemas") !== -1) {
                    addMessage(" Estoy aquí para escucharte y apoyarte. Puedes contarme cómo te sientes o preguntarme sobre: motivación, estrés, ansiedad, tristeza, o cualquier preocupación que tengas.", "bot");
                }
                else if (m.indexOf("Tristeza o desánimo") !== -1 || m.indexOf("ayuda emocional") !== -1 ||
                         m.indexOf("consejo") !== -1 || m.indexOf("problemas") !== -1) {
                    addMessage(" El simple hecho de estar aquí demuestra tu fortaleza", "bot");
                }
                // 🔹 RESPUESTA POR DEFECTO
                else {
                    addMessage('Puedo ayudarte con: recomendaciones de talleres, mostrar todas las opciones, ver tus inscripciones o brindarte apoyo emocional. ¿En qué necesitas ayuda?', "bot");
                }
            }

            function recomendarTalleres() {
                // Recomendar talleres que no estén inscritos
                var noInscritos = [];
                for (var i = 0; i < talleres.length; i++) {
                    var t = talleres[i];
                    if (talleresUsuario.indexOf(t.id) === -1) {
                        noInscritos.push(t);
                    }
                }
                
                var recomendados = noInscritos.slice(0, 3);
                
                if (recomendados.length === 0) {
                    addMessage("¡Ya estás inscrito en todos los talleres disponibles! ", "bot");
                    return;
                }
                
                addMessage("Te recomiendo estos talleres:", "bot");
                for (var i = 0; i < recomendados.length; i++) {
                    crearCard(recomendados[i]);
                }
            }

            function mostrarTodosTalleres() {
                addMessage(" Todos los talleres disponibles:", "bot");
                for (var i = 0; i < talleres.length; i++) {
                    crearCard(talleres[i]);
                }
            }

            function mostrarTalleresUsuario() {
                var inscritos = [];
                for (var i = 0; i < talleres.length; i++) {
                    var t = talleres[i];
                    if (talleresUsuario.indexOf(t.id) !== -1) {
                        inscritos.push(t);
                    }
                }
                
                if (inscritos.length === 0) {
                    addMessage("Aún no estás inscrito en ningún taller. ¿Te gustaría ver las opciones disponibles? 💜", "bot");
                    return;
                }

                addMessage(" Tus talleres inscritos:", "bot");
                for (var i = 0; i < inscritos.length; i++) {
                    crearCard(inscritos[i], true);
                }
            }

            function crearCard(t, inscrito) {
                if (inscrito === undefined) inscrito = false;
                
                var area = document.getElementById("chatMessages");
                var card = document.createElement("div");
                card.className = "recommendation-card" + (inscrito ? " taller-inscrito" : "");

                var html = '<div class="taller-content">' +
                           '<img src="' + t.imagen + '" alt="' + t.nombre + '" class="taller-imagen" ' +
                           'onerror="this.src=\'https://via.placeholder.com/80x60?text=Taller\'">' +
                           '<div class="taller-info">' +
                           '<strong>' + t.nombre + '</strong><br>' +
                           '-' + t.fecha + ' | - ' + t.horario + '<br>' +
                           '- ' + t.lugar + '<br>';

                if (!inscrito) {
                  
                } else {
                    html += '<button class="btn-inscribir inscrito" disabled>Ya inscrito</button>';
                }

                html += '</div></div>';
                card.innerHTML = html;
                area.appendChild(card);
                area.scrollTop = area.scrollHeight;
            }

            function inscribirTaller(id) {
                addMessage("Me quiero inscribir en el taller con ID: " + id, "user");
                setTimeout(function() {
                    addMessage('Para completar tu inscripción, por favor ve a la página de <a href="eventos.jsp" style="color: #EC407A; font-weight: bold;">Eventos</a> y selecciona el taller que te interesa. ¡Te esperamos! 🎉', "bot");
                }, 1000);
            }

            // Enter para enviar mensaje
            document.getElementById("userInput").addEventListener("keypress", function(e) {
                if (e.key === "Enter") {
                    sendMessage();
                }
            });
        </script>

    </body>
</html>