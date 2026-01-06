package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.FundraisingSupport;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 募捐支持记录数据访问对象
 */
public class FundraisingSupportDAO {

    public List<FundraisingSupport> findByActivityId(int activityId) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<FundraisingSupport> supports = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM FundraisingSupport WHERE ActivityId = ? ORDER BY CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, activityId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                FundraisingSupport support = mapResultSet(rs);
                supports.add(support);
            }
            return supports;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public boolean insert(FundraisingSupport support) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO FundraisingSupport (ActivityId, SupporterName, SupporterEmail, Amount, Message) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, support.getActivityId());
            stmt.setString(2, support.getSupporterName());
            stmt.setString(3, support.getSupporterEmail());
            stmt.setBigDecimal(4, support.getAmount());
            stmt.setString(5, support.getMessage());
            int result = stmt.executeUpdate();
            
            // 更新募捐活动的当前金额
            if (result > 0) {
                updateActivityAmount(conn, support.getActivityId(), support.getAmount());
            }
            
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }
    
    private void updateActivityAmount(Connection conn, int activityId, BigDecimal amount) throws SQLException {
        PreparedStatement stmt = null;
        try {
            String sql = "UPDATE FundraisingActivity SET CurrentAmount = COALESCE(CurrentAmount, 0) + ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setBigDecimal(1, amount);
            stmt.setInt(2, activityId);
            stmt.executeUpdate();
        } finally {
            if (stmt != null) stmt.close();
        }
    }

    private FundraisingSupport mapResultSet(ResultSet rs) throws SQLException {
        FundraisingSupport support = new FundraisingSupport();
        support.setId(rs.getInt("Id"));
        support.setActivityId(rs.getInt("ActivityId"));
        support.setSupporterName(rs.getString("SupporterName"));
        support.setSupporterEmail(rs.getString("SupporterEmail"));
        support.setAmount(rs.getBigDecimal("Amount"));
        support.setMessage(rs.getString("Message"));
        support.setCreateTime(rs.getTimestamp("CreateTime"));
        return support;
    }
}




