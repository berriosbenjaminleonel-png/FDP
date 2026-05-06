package com.feria.servlets;

import com.feria.db.ConexionDB;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/agregar")
public class Agregar extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");

        try {
            String nombre = req.getParameter("nombre");
            String precioStr = req.getParameter("precio");
            String imagen = req.getParameter("imagen");

            // VALIDACIÓN
            if(nombre == null || nombre.isEmpty() ||
               precioStr == null || precioStr.isEmpty() ||
               imagen == null || imagen.isEmpty()){

                res.getWriter().println("❌ Faltan datos");
                return;
            }

            double precio;
            try {
                precio = Double.parseDouble(precioStr);
            } catch(Exception e){
                res.getWriter().println("❌ Precio inválido");
                return;
            }

            Connection con = ConexionDB.conectar();

            if(con == null){
                res.getWriter().println("❌ Error conexión DB");
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO productos(nombre, precio, imagen) VALUES(?,?,?)"
            );

            ps.setString(1, nombre);
            ps.setDouble(2, precio);
            ps.setString(3, imagen);

            ps.executeUpdate();

            res.sendRedirect("listar");

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("❌ ERROR GENERAL");
        }
    }
}