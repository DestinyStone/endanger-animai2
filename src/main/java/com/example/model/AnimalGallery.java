package com.example.model;

/**
 * 动物图库实体类
 */
public class AnimalGallery {
    private int id;
    private int animalId;
    private String imageUrl;
    private String imageTitle;
    private String imageDescription;

    public AnimalGallery() {
    }

    public AnimalGallery(int animalId, String imageUrl, String imageTitle, String imageDescription) {
        this.animalId = animalId;
        this.imageUrl = imageUrl;
        this.imageTitle = imageTitle;
        this.imageDescription = imageDescription;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getAnimalId() {
        return animalId;
    }

    public void setAnimalId(int animalId) {
        this.animalId = animalId;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getImageTitle() {
        return imageTitle;
    }

    public void setImageTitle(String imageTitle) {
        this.imageTitle = imageTitle;
    }

    public String getImageDescription() {
        return imageDescription;
    }

    public void setImageDescription(String imageDescription) {
        this.imageDescription = imageDescription;
    }
}




