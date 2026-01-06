package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.Donation;
import java.sql.*;

/**
 * 捐赠数据访问对象
 */
public class DonationDAO {

    /**
     * 插入捐赠记录
     */
    public boolean insert(Donation donation) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, donation.getName());
            stmt.setString(2, donation.getEmail());
            stmt.setInt(3, donation.getAmount());
            stmt.setString(4, donation.getPurpose());
            stmt.setString(5, donation.getFrequency());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }
}




