
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    session.invalidate(); // destruye la sesión
    response.sendRedirect("login.jsp"); // redirige al login
%>
