package com.addressbook.bean;

public class Contact {
    private int id;
    private int userId;
    private String name;
    private String phone;
    private String email;
    private String school;
    private String wechat;
    private String qq;
    private String birthday;
    private String address;
    private String remark;

    // 构造方法
    public Contact() {}

    // getter and setter（IDEA右键 → Generate → Getter and Setter 全选生成）
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getSchool() { return school; }
    public void setSchool(String school) { this.school = school; }

    public String getWechat() { return wechat; }
    public void setWechat(String wechat) { this.wechat = wechat; }

    public String getQq() { return qq; }
    public void setQq(String qq) { this.qq = qq; }

    public String getBirthday() { return birthday; }
    public void setBirthday(String birthday) { this.birthday = birthday; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getRemark() { return remark; }
    public void setRemark(String remark) { this.remark = remark; }

    private String tags;

    // getter setter
    public String getTags() { return tags; }
    public void setTags(String tags) { this.tags = tags; }
}