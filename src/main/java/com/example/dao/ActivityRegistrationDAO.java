package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.ActivityRegistration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 活动报名数据访问对象
 */
public class ActivityRegistrationDAO {

    public boolean insert(ActivityRegistration registration) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO ActivityRegistration (ActivityId, UserId, Name, Phone, Email) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, registration.getActivityId());
            if (registration.getUserId() != null) {
                stmt.setInt(2, registration.getUserId());
            } else {
                stmt.setNull(2, Types.INTEGER);
            }
            stmt.setString(3, registration.getName());
            stmt.setString(4, registration.getPhone());
            stmt.setString(5, registration.getEmail());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean exists(int activityId, String email) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM ActivityRegistration WHERE ActivityId = ? AND Email = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, activityId);
            stmt.setString(2, email);
            rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public boolean existsByUserId(int activityId, int userId) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM ActivityRegistration WHERE ActivityId = ? AND UserId = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, activityId);
            stmt.setInt(2, userId);
            rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public List<ActivityRegistration> findByActivityId(int activityId) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<ActivityRegistration> registrations = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT r.*, a.ActivityName FROM ActivityRegistration r " +
                        "LEFT JOIN SpecialActivity a ON r.ActivityId = a.Id " +
                        "WHERE r.ActivityId = ? ORDER BY r.CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, activityId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                ActivityRegistration registration = mapResultSet(rs);
                registrations.add(registration);
            }
            return registrations;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    private ActivityRegistration mapResultSet(ResultSet rs) throws SQLException {
        ActivityRegistration registration = new ActivityRegistration();
        registration.setId(rs.getInt("Id"));
        registration.setActivityId(rs.getInt("ActivityId"));
        int userId = rs.getInt("UserId");
        if (!rs.wasNull()) {
            registration.setUserId(userId);
        }
        registration.setName(rs.getString("Name"));
        registration.setPhone(rs.getString("Phone"));
        registration.setEmail(rs.getString("Email"));
        registration.setCreateTime(rs.getTimestamp("CreateTime"));
        registration.setActivityName(rs.getString("ActivityName"));
        return registration;
    }
}

