package com.addressbook.bean;

import java.sql.Date;
import java.sql.Time;

public class Remind {
    private int id;
    private int userId;
    private String title;
    private Date remindDate;
    private Time remindTime;
    private String type;        // birthday / meeting / custom
    private String repeatType;  // none / yearly
    private boolean isActive;
    private String createdAt;

    // getter 和 setter（全都要！！！）
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public Date getRemindDate() { return remindDate; }
    public void setRemindDate(Date remindDate) { this.remindDate = remindDate; }

    public Time getRemindTime() { return remindTime; }
    public void setRemindTime(Time remindTime) { this.remindTime = remindTime; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getRepeatType() { return repeatType; }
    public void setRepeatType(String repeatType) { this.repeatType = repeatType; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean isActive) { this.isActive = isActive; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}