package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.Comment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 评论数据访问对象
 */
public class CommentDAO {

    public List<Comment> findAll(String status) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Comment> comments = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT c.*, u.UserName, u.RealName FROM Comment c " +
                        "LEFT JOIN T_User u ON c.UserId = u.Id WHERE 1=1";
            if (status != null && !status.trim().isEmpty()) {
                sql += " AND c.Status = ?";
            }
            sql += " ORDER BY c.CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            if (status != null && !status.trim().isEmpty()) {
                stmt.setString(1, status);
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                Comment comment = mapResultSet(rs);
                comments.add(comment);
            }
            return comments;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public List<Comment> findApprovedComments() throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Comment> comments = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT c.*, u.UserName, u.RealName FROM Comment c " +
                        "LEFT JOIN T_User u ON c.UserId = u.Id " +
                        "WHERE c.Status = 'approved' AND c.ParentId IS NULL " +
                        "ORDER BY c.CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                Comment comment = mapResultSet(rs);
                comments.add(comment);
            }
            
            // 加载回复（使用新连接）
            for (Comment comment : comments) {
                comment.setReplies(findReplies(comment.getId()));
            }
            
            return comments;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    private List<Comment> findReplies(int parentId) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Comment> replies = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT c.*, u.UserName, u.RealName FROM Comment c " +
                        "LEFT JOIN T_User u ON c.UserId = u.Id " +
                        "WHERE c.ParentId = ? AND c.Status = 'approved' " +
                        "ORDER BY c.CreateTime ASC";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, parentId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                replies.add(mapResultSet(rs));
            }
            return replies;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public boolean insert(Comment comment) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO Comment (UserId, ParentId, Content, Status) VALUES (?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, comment.getUserId());
            if (comment.getParentId() != null) {
                stmt.setInt(2, comment.getParentId());
            } else {
                stmt.setNull(2, Types.INTEGER);
            }
            stmt.setString(3, comment.getContent());
            stmt.setString(4, comment.getStatus() != null ? comment.getStatus() : "pending");
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean updateStatus(int id, String status) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE Comment SET Status = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, id);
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
            String sql = "DELETE FROM Comment WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    private Comment mapResultSet(ResultSet rs) throws SQLException {
        Comment comment = new Comment();
        comment.setId(rs.getInt("Id"));
        comment.setUserId(rs.getInt("UserId"));
        int parentId = rs.getInt("ParentId");
        if (!rs.wasNull()) {
            comment.setParentId(parentId);
        }
        comment.setContent(rs.getString("Content"));
        comment.setStatus(rs.getString("Status"));
        comment.setCreateTime(rs.getTimestamp("CreateTime"));
        comment.setUpdateTime(rs.getTimestamp("UpdateTime"));
        comment.setUsername(rs.getString("UserName"));
        comment.setRealName(rs.getString("RealName"));
        return comment;
    }
}

