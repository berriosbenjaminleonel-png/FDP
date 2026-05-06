package com.feria.servlets;

import com.feria.db.ConexionDB;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/eliminar")
public class Eliminar extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            Connection con = ConexionDB.conectar();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM productos WHERE id=?"
            );

            ps.setInt(1, Integer.parseInt(req.getParameter("id")));
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("listar");
    }
}