package com.addressbook.dao;

import com.addressbook.bean.Contact;
import com.addressbook.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDao {

    // 查询当前用户的所有联系人
    public List<Contact> getContactsByUserId(int userId) {
        List<Contact> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM contact WHERE user_id = ? AND is_deleted = 0 ORDER BY name";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }

    public Contact getContactById(int id) {
        Contact c = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM contact WHERE id = ? AND is_deleted = 0";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                c = new Contact();
                c.setId(rs.getInt("id"));
                c.setUserId(rs.getInt("user_id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return c;
    }

    // 搜索联系人（模糊搜索姓名、电话、学校）
    public List<Contact> searchContacts(int userId, String keyword) {
        List<Contact> list = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) {
            return getContactsByUserId(userId);  // 没关键字返回全部
        }

        keyword = "%" + keyword.trim() + "%";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM contact WHERE user_id = ? AND is_deleted = 0 " +
                    "AND (name LIKE ? OR phone LIKE ? OR school LIKE ?) ORDER BY name";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, keyword);
            ps.setString(3, keyword);
            ps.setString(4, keyword);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
    public List<Contact> getDeletedContactsByUserId(int userId) {
        List<Contact> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM contact WHERE user_id = ? AND is_deleted = 1 ORDER BY name";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
    // 获取即将生日联系人（今天 + 未来days天内）
    public List<Contact> getUpcomingBirthdays(int userId, int days) {
        List<Contact> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            // MySQL技巧：只比对月日，忽略年份
            String sql = "SELECT * FROM contact " +
                    "WHERE user_id = ? AND is_deleted = 0 AND birthday IS NOT NULL " +
                    "AND DATE_FORMAT(birthday, '%m-%d') >= DATE_FORMAT(CURDATE(), '%m-%d') " +
                    "AND DATE_FORMAT(birthday, '%m-%d') <= DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL ? DAY), '%m-%d') " +
                    "ORDER BY DATE_FORMAT(birthday, '%m-%d')";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, days);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setBirthday(rs.getString("birthday"));
                list.add(c);
            }

            // 处理跨年情况（比如今天12月30，提醒1月1日的）
            sql = "SELECT * FROM contact " +
                    "WHERE user_id = ? AND is_deleted = 0 AND birthday IS NOT NULL " +
                    "AND DATE_FORMAT(birthday, '%m-%d') < DATE_FORMAT(CURDATE(), '%m-%d') " +
                    "AND DATE_FORMAT(birthday, '%m-%d') <= DATE_FORMAT(DATE_ADD(CURDATE(), INTERVAL ? DAY), '%m-%d')";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, days);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setBirthday(rs.getString("birthday")); // 显示完整日期，但提醒是明年
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
    // 搜索外部联系人（公共）
    public List<Contact> searchExternalContacts(String keyword) {
        List<Contact> list = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) {
            return list; // 没关键字返回空
        }

        keyword = "%" + keyword.trim() + "%";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM external_contact " +
                    "WHERE name LIKE ? OR phone LIKE ? OR school LIKE ? OR email LIKE ? " +
                    "ORDER BY name LIMIT 20";
            ps = conn.prepareStatement(sql);
            ps.setString(1, keyword);
            ps.setString(2, keyword);
            ps.setString(3, keyword);
            ps.setString(4, keyword);
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
    public List<Contact> getContactsByTag(int userId, String tag) {
        List<Contact> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM contact WHERE user_id = ? AND is_deleted = 0 AND tags LIKE ? ORDER BY name";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, "%" + tag + "%");
            rs = ps.executeQuery();

            while (rs.next()) {
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
                c.setTags(rs.getString("tags"));  // 新增
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
    public Contact getExternalContactById(int id) {
        Contact c = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM external_contact WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                c = new Contact();
                c.setName(rs.getString("name"));
                c.setPhone(rs.getString("phone"));
                c.setEmail(rs.getString("email"));
                c.setSchool(rs.getString("school"));
                c.setWechat(rs.getString("wechat"));
                c.setQq(rs.getString("qq"));
                c.setBirthday(rs.getString("birthday"));
                c.setAddress(rs.getString("address"));
                c.setRemark(rs.getString("remark"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return c;
    }
}