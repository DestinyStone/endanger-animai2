package com.example.util;

import java.sql.*;

public class DBConnection {
//    private static final String URL = "jdbc:mysql://47.109.195.47:3306/EndangeredAnimals?useUnicode=true&characterEncoding=UTF-8&useSSL=false&serverTimezone=Asia/Shanghai";
//    private static final String USER = "sakura";
//    private static final String PASSWORD = "1314DestinyStone";
private static final String URL = "jdbc:mysql://localhost:3306/EndangeredAnimals?useUnicode=true&characterEncoding=UTF-8&useSSL=false&serverTimezone=Asia/Shanghai";
    private static final String USER = "root";
    private static final String PASSWORD = "123456";
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("JDBC驱动加载失败", e);
        }
    }

    // 添加资源关闭方法（支持PreparedStatement和ResultSet）
    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


     public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println("数据库连接成功！");
            System.out.println("连接对象：" + conn);
        } catch (SQLException e) {
            System.err.println("数据库连接失败：");
            e.printStackTrace();
        }
    }
}



