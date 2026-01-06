package com.example.dao;

import com.example.util.DBConnection;
import com.example.model.Animal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 濒危动物数据访问对象
 */
public class AnimalDAO {

    /**
     * 查询所有动物（支持字段查询）
     */
    public List<Animal> findAll(String keyword) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Animal> animals = new ArrayList<>();

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT a.*, c.CategoryName FROM Animal a " +
                        "LEFT JOIN AnimalCategory c ON a.CategoryId = c.Id WHERE 1=1";
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND (a.AnimalName LIKE ? OR a.ScientificName LIKE ? OR c.CategoryName LIKE ?)";
            }
            sql += " ORDER BY a.CreateTime DESC";
            stmt = conn.prepareStatement(sql);
            if (keyword != null && !keyword.trim().isEmpty()) {
                String likeKeyword = "%" + keyword + "%";
                stmt.setString(1, likeKeyword);
                stmt.setString(2, likeKeyword);
                stmt.setString(3, likeKeyword);
            }
            rs = stmt.executeQuery();

            while (rs.next()) {
                Animal animal = mapResultSetToAnimal(rs);
                animals.add(animal);
            }
            return animals;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 根据ID查询动物
     */
    public Animal findById(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT a.*, c.CategoryName FROM Animal a " +
                        "LEFT JOIN AnimalCategory c ON a.CategoryId = c.Id WHERE a.Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToAnimal(rs);
            }
            return null;
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
    }

    /**
     * 插入动物
     */
    public boolean insert(Animal animal) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO Animal (CategoryId, AnimalName, ScientificName, Habitat, Description, Status, ImageUrl) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, animal.getCategoryId());
            stmt.setString(2, animal.getAnimalName());
            stmt.setString(3, animal.getScientificName());
            stmt.setString(4, animal.getHabitat());
            stmt.setString(5, animal.getDescription());
            stmt.setString(6, animal.getStatus());
            stmt.setString(7, animal.getImageUrl());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    /**
     * 更新动物
     */
    public boolean update(Animal animal) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "UPDATE Animal SET CategoryId = ?, AnimalName = ?, ScientificName = ?, " +
                        "Habitat = ?, Description = ?, Status = ?, ImageUrl = ? WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, animal.getCategoryId());
            stmt.setString(2, animal.getAnimalName());
            stmt.setString(3, animal.getScientificName());
            stmt.setString(4, animal.getHabitat());
            stmt.setString(5, animal.getDescription());
            stmt.setString(6, animal.getStatus());
            stmt.setString(7, animal.getImageUrl());
            stmt.setInt(8, animal.getId());
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    /**
     * 删除动物
     */
    public boolean delete(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "DELETE FROM Animal WHERE Id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int result = stmt.executeUpdate();
            return result > 0;
        } finally {
            DBConnection.close(conn, stmt, null);
        }
    }

    private Animal mapResultSetToAnimal(ResultSet rs) throws SQLException {
        Animal animal = new Animal();
        animal.setId(rs.getInt("Id"));
        animal.setCategoryId(rs.getInt("CategoryId"));
        animal.setAnimalName(rs.getString("AnimalName"));
        animal.setScientificName(rs.getString("ScientificName"));
        animal.setHabitat(rs.getString("Habitat"));
        animal.setDescription(rs.getString("Description"));
        animal.setStatus(rs.getString("Status"));
        animal.setImageUrl(rs.getString("ImageUrl"));
        animal.setCategoryName(rs.getString("CategoryName"));
        return animal;
    }
}




