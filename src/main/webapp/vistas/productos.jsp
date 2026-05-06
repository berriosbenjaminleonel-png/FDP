<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.feria.mod.Producto" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Productos FDP</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/style.css">
</head>
<body>

<header>
    <h1>FDP</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/">Inicio</a>
        <a href="${pageContext.request.contextPath}/vistas/formulario.jsp">Agregar</a>
    </nav>
</header>

<section>
    <h2>Lista de Productos</h2>

<%
ArrayList<Producto> lista = (ArrayList<Producto>) request.getAttribute("lista");

if(lista == null || lista.isEmpty()){
%>

    <p>No hay productos cargados.</p>

<%
}else{
%>

    <div class="productos-grid">

<%
for(Producto p : lista){
%>

        <div class="producto-card">

            <img src="${pageContext.request.contextPath}/<%= p.getImagen() %>"
                 alt="<%= p.getNombre() %>"
                 onerror="this.src='https://via.placeholder.com/250x180?text=Sin+Imagen'">

            <h3><%= p.getNombre() %></h3>

            <p>$<%= p.getPrecio() %></p>

            <div class="acciones">
                <a href="${pageContext.request.contextPath}/editar?id=<%= p.getId() %>">Editar</a>
                <a href="${pageContext.request.contextPath}/eliminar?id=<%= p.getId() %>">Eliminar</a>
            </div>

        </div>

<%
}
%>

    </div>

<%
}
%>

</section>

</body>
</html>