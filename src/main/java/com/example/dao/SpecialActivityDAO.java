package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.SpecialActivity;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 专题活动数据访问对象
 */
public class SpecialActivityDAO {

    public List<SpecialActivity> findAll(String keyword) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<SpecialActivity> activities = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM SpecialActivity WHERE 1=1";
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND (ActivityName LIKE ? OR ActivityType LIKE ? OR Location LIKE ?)";
            }
            sql += " ORDER BY CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            if (keyword != null && !keyword.trim().isEmpty()) {
                String likeKeyword = "%" + keyword + "%";
                stmt.setString(1, likeKeyword);
                stmt.setString(2, likeKeyword);
                stmt.setString(3, likeKeyword);
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                SpecialActivity activity = mapResultSet(rs);
                activities.add(activity);
            }
            return activities;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public SpecialActivity findById(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM SpecialActivity WHERE Id = ?";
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

    public boolean insert(SpecialActivity activity) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO SpecialActivity (ActivityName, ActivityType, Description, " +
                        "StartDate, EndDate, Location, ImageUrl, Status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, activity.getActivityName());
            stmt.setString(2, activity.getActivityType());
            stmt.setString(3, activity.getDescription());
            stmt.setTimestamp(4, activity.getStartDate() != null ? new Timestamp(activity.getStartDate().getTime()) : null);
            stmt.setTimestamp(5, activity.getEndDate() != null ? new Timestamp(activity.getEndDate().getTime()) : null);
            stmt.setString(6, activity.getLocation());
            stmt.setString(7, activity.getImageUrl());
            stmt.setString(8, activity.getStatus());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean update(SpecialActivity activity) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE SpecialActivity SET ActivityName = ?, ActivityType = ?, Description = ?, " +
                        "StartDate = ?, EndDate = ?, Location = ?, ImageUrl = ?, Status = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, activity.getActivityName());
            stmt.setString(2, activity.getActivityType());
            stmt.setString(3, activity.getDescription());
            stmt.setTimestamp(4, activity.getStartDate() != null ? new Timestamp(activity.getStartDate().getTime()) : null);
            stmt.setTimestamp(5, activity.getEndDate() != null ? new Timestamp(activity.getEndDate().getTime()) : null);
            stmt.setString(6, activity.getLocation());
            stmt.setString(7, activity.getImageUrl());
            stmt.setString(8, activity.getStatus());
            stmt.setInt(9, activity.getId());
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
            String sql = "DELETE FROM SpecialActivity WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    private SpecialActivity mapResultSet(ResultSet rs) throws SQLException {
        SpecialActivity activity = new SpecialActivity();
        activity.setId(rs.getInt("Id"));
        activity.setActivityName(rs.getString("ActivityName"));
        activity.setActivityType(rs.getString("ActivityType"));
        activity.setDescription(rs.getString("Description"));
        activity.setStartDate(rs.getTimestamp("StartDate"));
        activity.setEndDate(rs.getTimestamp("EndDate"));
        activity.setLocation(rs.getString("Location"));
        activity.setImageUrl(rs.getString("ImageUrl"));
        activity.setStatus(rs.getString("Status"));
        return activity;
    }
}




