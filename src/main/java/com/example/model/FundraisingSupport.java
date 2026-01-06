package com.example.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 募捐支持记录实体类
 */
public class FundraisingSupport {
    private int id;
    private int activityId;
    private String supporterName;
    private String supporterEmail;
    private BigDecimal amount;
    private String message;
    private Date createTime;

    public FundraisingSupport() {
    }

    public FundraisingSupport(int activityId, String supporterName, String supporterEmail,
                             BigDecimal amount, String message) {
        this.activityId = activityId;
        this.supporterName = supporterName;
        this.supporterEmail = supporterEmail;
        this.amount = amount;
        this.message = message;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getActivityId() {
        return activityId;
    }

    public void setActivityId(int activityId) {
        this.activityId = activityId;
    }

    public String getSupporterName() {
        return supporterName;
    }

    public void setSupporterName(String supporterName) {
        this.supporterName = supporterName;
    }

    public String getSupporterEmail() {
        return supporterEmail;
    }

    public void setSupporterEmail(String supporterEmail) {
        this.supporterEmail = supporterEmail;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
}




