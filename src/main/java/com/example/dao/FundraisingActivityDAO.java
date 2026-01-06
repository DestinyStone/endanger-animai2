package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.FundraisingActivity;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 募捐活动数据访问对象
 */
public class FundraisingActivityDAO {

    public List<FundraisingActivity> findAll(String keyword) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<FundraisingActivity> activities = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT f.*, COUNT(s.Id) as SupportCount FROM FundraisingActivity f " +
                        "LEFT JOIN FundraisingSupport s ON f.Id = s.ActivityId WHERE 1=1";
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND f.ActivityName LIKE ?";
            }
            sql += " GROUP BY f.Id ORDER BY f.CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            if (keyword != null && !keyword.trim().isEmpty()) {
                stmt.setString(1, "%" + keyword + "%");
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                FundraisingActivity activity = mapResultSet(rs);
                activities.add(activity);
            }
            return activities;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public FundraisingActivity findById(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT f.*, COUNT(s.Id) as SupportCount FROM FundraisingActivity f " +
                        "LEFT JOIN FundraisingSupport s ON f.Id = s.ActivityId WHERE f.Id = ? GROUP BY f.Id";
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

    public boolean insert(FundraisingActivity activity) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO FundraisingActivity (ActivityName, Description, TargetAmount, " +
                        "CurrentAmount, StartDate, EndDate, ImageUrl, Status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, activity.getActivityName());
            stmt.setString(2, activity.getDescription());
            stmt.setBigDecimal(3, activity.getTargetAmount());
            stmt.setBigDecimal(4, activity.getCurrentAmount() != null ? activity.getCurrentAmount() : BigDecimal.ZERO);
            stmt.setTimestamp(5, activity.getStartDate() != null ? new Timestamp(activity.getStartDate().getTime()) : null);
            stmt.setTimestamp(6, activity.getEndDate() != null ? new Timestamp(activity.getEndDate().getTime()) : null);
            stmt.setString(7, activity.getImageUrl());
            stmt.setString(8, activity.getStatus());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean update(FundraisingActivity activity) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE FundraisingActivity SET ActivityName = ?, Description = ?, TargetAmount = ?, " +
                        "StartDate = ?, EndDate = ?, ImageUrl = ?, Status = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, activity.getActivityName());
            stmt.setString(2, activity.getDescription());
            stmt.setBigDecimal(3, activity.getTargetAmount());
            stmt.setTimestamp(4, activity.getStartDate() != null ? new Timestamp(activity.getStartDate().getTime()) : null);
            stmt.setTimestamp(5, activity.getEndDate() != null ? new Timestamp(activity.getEndDate().getTime()) : null);
            stmt.setString(6, activity.getImageUrl());
            stmt.setString(7, activity.getStatus());
            stmt.setInt(8, activity.getId());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean delete(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "DELETE FROM FundraisingActivity WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    private FundraisingActivity mapResultSet(ResultSet rs) throws SQLException {
        FundraisingActivity activity = new FundraisingActivity();
        activity.setId(rs.getInt("Id"));
        activity.setActivityName(rs.getString("ActivityName"));
        activity.setDescription(rs.getString("Description"));
        activity.setTargetAmount(rs.getBigDecimal("TargetAmount"));
        BigDecimal currentAmount = rs.getBigDecimal("CurrentAmount");
        activity.setCurrentAmount(currentAmount != null ? currentAmount : BigDecimal.ZERO);
        activity.setStartDate(rs.getTimestamp("StartDate"));
        activity.setEndDate(rs.getTimestamp("EndDate"));
        activity.setImageUrl(rs.getString("ImageUrl"));
        activity.setStatus(rs.getString("Status"));
        int supportCount = rs.getInt("SupportCount");
        activity.setSupportCount(supportCount);
        return activity;
    }
}

