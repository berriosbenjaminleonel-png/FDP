package com.feria.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConexionDB {

    public static Connection conectar() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/feria",
                "root",
                ""
            );
        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}