package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.User;
import java.sql.*;

/**
 * 用户数据访问对象
 */
public class UserDAO {

    /**
     * 根据用户名和密码查询用户
     */
    public User findByUsernameAndPassword(String username, String password) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM T_User WHERE UserName = ? AND Password = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSet(rs);
            }
            return null;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 根据用户名查询用户
     */
    public User findByUsername(String username) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM T_User WHERE UserName = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSet(rs);
            }
            return null;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 根据邮箱查询用户
     */
    public User findByEmail(String email) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM T_User WHERE Email = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSet(rs);
            }
            return null;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 插入新用户
     */
    public boolean insert(User user) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email) VALUES (?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getRole() != null ? user.getRole() : "user");
            stmt.setString(4, user.getRealName());
            stmt.setString(5, user.getPhone());
            stmt.setString(6, user.getEmail());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    /**
     * 查询所有用户（支持字段查询）
     */
    public java.util.List<User> findAll(String keyword) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        java.util.List<User> users = new java.util.ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM T_User WHERE 1=1";
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND (UserName LIKE ? OR Role LIKE ?)";
            }
            sql += " ORDER BY CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            if (keyword != null && !keyword.trim().isEmpty()) {
                String likeKeyword = "%" + keyword + "%";
                stmt.setString(1, likeKeyword);
                stmt.setString(2, likeKeyword);
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                users.add(mapResultSet(rs));
            }
            return users;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 根据ID查询用户
     */
    public User findById(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM T_User WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSet(rs);
            }
            return null;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 更新用户
     */
    public boolean update(User user) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE T_User SET UserName = ?, Password = ?, Role = ?, RealName = ?, Phone = ?, Email = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getRole());
            stmt.setString(4, user.getRealName());
            stmt.setString(5, user.getPhone());
            stmt.setString(6, user.getEmail());
            stmt.setInt(7, user.getId());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    /**
     * 映射ResultSet到User对象
     */
    private User mapResultSet(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("Id"));
        user.setUsername(rs.getString("UserName"));
        user.setPassword(rs.getString("Password"));
        user.setRole(rs.getString("Role"));
        user.setRealName(rs.getString("RealName"));
        user.setPhone(rs.getString("Phone"));
        user.setEmail(rs.getString("Email"));
        return user;
    }

    /**
     * 删除用户
     */
    public boolean delete(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "DELETE FROM T_User WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }
}

