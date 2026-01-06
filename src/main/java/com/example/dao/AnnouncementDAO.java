package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.Announcement;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 公告与法制数据访问对象
 */
public class AnnouncementDAO {

    public List<Announcement> findAll(String keyword, String type) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Announcement> announcements = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM Announcement WHERE 1=1";
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND (Title LIKE ? OR Content LIKE ?)";
            }
            if (type != null && !type.trim().isEmpty()) {
                sql += " AND Type = ?";
            }
            sql += " ORDER BY PublishTime DESC";
            stmt = conn.prepareStatement(sql);
            int paramIndex = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                String likeKeyword = "%" + keyword + "%";
                stmt.setString(paramIndex++, likeKeyword);
                stmt.setString(paramIndex++, likeKeyword);
            }
            if (type != null && !type.trim().isEmpty()) {
                stmt.setString(paramIndex++, type);
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                Announcement announcement = mapResultSet(rs);
                announcements.add(announcement);
            }
            return announcements;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public Announcement findById(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM Announcement WHERE Id = ?";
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

    public boolean insert(Announcement announcement) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO Announcement (Title, Content, Type, Author, Status) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, announcement.getTitle());
            stmt.setString(2, announcement.getContent());
            stmt.setString(3, announcement.getType());
            stmt.setString(4, announcement.getAuthor());
            stmt.setString(5, announcement.getStatus());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean update(Announcement announcement) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE Announcement SET Title = ?, Content = ?, Type = ?, Author = ?, Status = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, announcement.getTitle());
            stmt.setString(2, announcement.getContent());
            stmt.setString(3, announcement.getType());
            stmt.setString(4, announcement.getAuthor());
            stmt.setString(5, announcement.getStatus());
            stmt.setInt(6, announcement.getId());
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
            String sql = "DELETE FROM Announcement WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    private Announcement mapResultSet(ResultSet rs) throws SQLException {
        Announcement announcement = new Announcement();
        announcement.setId(rs.getInt("Id"));
        announcement.setTitle(rs.getString("Title"));
        announcement.setContent(rs.getString("Content"));
        announcement.setType(rs.getString("Type"));
        announcement.setPublishTime(rs.getTimestamp("PublishTime"));
        announcement.setAuthor(rs.getString("Author"));
        announcement.setStatus(rs.getString("Status"));
        return announcement;
    }
}




