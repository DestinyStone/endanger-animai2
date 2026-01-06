package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.AnimalCategory;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 动物分类数据访问对象
 */
public class AnimalCategoryDAO {

    public List<AnimalCategory> findAll() throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<AnimalCategory> categories = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT * FROM AnimalCategory ORDER BY CategoryName";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                AnimalCategory category = new AnimalCategory();
                category.setId(rs.getInt("Id"));
                category.setCategoryName(rs.getString("CategoryName"));
                category.setDescription(rs.getString("Description"));
                categories.add(category);
            }
            return categories;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    public boolean insert(AnimalCategory category) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO AnimalCategory (CategoryName, Description) VALUES (?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, category.getCategoryName());
            stmt.setString(2, category.getDescription());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    public boolean update(AnimalCategory category) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE AnimalCategory SET CategoryName = ?, Description = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, category.getCategoryName());
            stmt.setString(2, category.getDescription());
            stmt.setInt(3, category.getId());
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
            String sql = "DELETE FROM AnimalCategory WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }
}




