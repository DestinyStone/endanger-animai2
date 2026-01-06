package com.example.model;

/**
 * 捐赠实体类
 */
public class Donation {
    private int id;
    private String name;
    private String email;
    private int amount;
    private String purpose;
    private String frequency;

    public Donation() {
    }

    public Donation(String name, String email, int amount, String purpose, String frequency) {
        this.name = name;
        this.email = email;
        this.amount = amount;
        this.purpose = purpose;
        this.frequency = frequency;
    }

    public Donation(int id, String name, String email, int amount, String purpose, String frequency) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.amount = amount;
        this.purpose = purpose;
        this.frequency = frequency;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getAmount() {
        return amount;
    }

    public void setAmount(int amount) {
        this.amount = amount;
    }

    public String getPurpose() {
        return purpose;
    }

    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }

    public String getFrequency() {
        return frequency;
    }

    public void setFrequency(String frequency) {
        this.frequency = frequency;
    }

    @Override
    public String toString() {
        return "Donation{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", amount=" + amount +
                ", purpose='" + purpose + '\'' +
                ", frequency='" + frequency + '\'' +
                '}';
    }
}




