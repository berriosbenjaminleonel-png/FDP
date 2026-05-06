<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FDP | Inicio</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/style.css">
</head>
<body>

<header>
    <h1>FDP</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/listar">Productos</a>
        <a href="${pageContext.request.contextPath}/vistas/formulario.jsp">Agregar Producto</a>
    </nav>
</header>

<section class="hero">
    <h2>Feria de Platos</h2>
    <p>Administrá los productos de tu feria</p>

    <a href="${pageContext.request.contextPath}/listar" class="btn-principal">
        Ver Productos
    </a>
</section>

</body>
</html>