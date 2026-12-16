package com.example.demo1;

import java.sql.*;

public class DBHandler {
    private Connection connection;
    public DBHandler(){
        try {
            DBConnection();
        } catch (Exception e) {
            System.out.println("Не удалось подключится к БД " + e.getMessage());
        }
    }

    public void DBConnection() throws SQLException{
        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/postgres";
            String user = "postgres";
            String password = "1234";
            connection = DriverManager.getConnection(url,user,password);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Connection getConnection () throws SQLException {
        if(connection == null || connection.isClosed()){
            DBConnection();
        }
        return connection;
    }

    public ResultSet executeQuery(String query) throws SQLException {
        PreparedStatement stmt = connection.prepareStatement(query);
        return stmt.executeQuery();
    }
}
