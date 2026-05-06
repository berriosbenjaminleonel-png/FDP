<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Agregar Producto</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/style.css">
</head>
<body>

<header>
    <h1>FDP</h1>
</header>

<section>
    <h2>Agregar Producto</h2>

    <form class="form-flowpro" action="${pageContext.request.contextPath}/agregar" method="post">

        <input type="text" name="nombre" placeholder="Nombre" required>

        <input type="number" step="0.01" name="precio" placeholder="Precio" required>

        <input type="text" name="imagen" placeholder="imagenes/hamburguesa.jpg" required>

        <button type="submit">Guardar Producto</button>

    </form>

</section>

</body>
</html>