package com.example.model;

/**
 * 濒危动物实体类
 */
public class Animal {
    private int id;
    private int categoryId;
    private String animalName;
    private String scientificName;
    private String habitat;
    private String description;
    private String status;
    private String imageUrl;
    private String categoryName; // 用于显示

    public Animal() {
    }

    public Animal(int categoryId, String animalName, String scientificName, String habitat, 
                  String description, String status, String imageUrl) {
        this.categoryId = categoryId;
        this.animalName = animalName;
        this.scientificName = scientificName;
        this.habitat = habitat;
        this.description = description;
        this.status = status;
        this.imageUrl = imageUrl;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getAnimalName() {
        return animalName;
    }

    public void setAnimalName(String animalName) {
        this.animalName = animalName;
    }

    public String getScientificName() {
        return scientificName;
    }

    public void setScientificName(String scientificName) {
        this.scientificName = scientificName;
    }

    public String getHabitat() {
        return habitat;
    }

    public void setHabitat(String habitat) {
        this.habitat = habitat;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }
}




