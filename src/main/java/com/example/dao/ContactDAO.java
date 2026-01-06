package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.Contact;
import java.sql.*;

/**
 * 联系表单数据访问对象
 */
public class ContactDAO {

    /**
     * 插入联系表单
     */
    public boolean insert(Contact contact) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO Contact (Name, Email, Subject, Message) VALUES (?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, contact.getName());
            stmt.setString(2, contact.getEmail());
            stmt.setString(3, contact.getSubject());
            stmt.setString(4, contact.getMessage());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }
}




