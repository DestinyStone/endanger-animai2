package com.example.model;

import java.util.Date;

/**
 * 公告与法制实体类
 */
public class Announcement {
    private int id;
    private String title;
    private String content;
    private String type; // announcement 或 law
    private Date publishTime;
    private String author;
    private String status; // published 或 draft

    public Announcement() {
    }

    public Announcement(String title, String content, String type, String author, String status) {
        this.title = title;
        this.content = content;
        this.type = type;
        this.author = author;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public Date getPublishTime() {
        return publishTime;
    }

    public void setPublishTime(Date publishTime) {
        this.publishTime = publishTime;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}




