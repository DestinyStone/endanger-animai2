package com.example.model;

/**
 * 动物分类实体类
 */
public class AnimalCategory {
    private int id;
    private String categoryName;
    private String description;

    public AnimalCategory() {
    }

    public AnimalCategory(String categoryName, String description) {
        this.categoryName = categoryName;
        this.description = description;
    }

    public AnimalCategory(int id, String categoryName, String description) {
        this.id = id;
        this.categoryName = categoryName;
        this.description = description;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}




