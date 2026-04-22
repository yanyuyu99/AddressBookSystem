package com.addressbook.dao;

import com.addressbook.bean.Remind;
import com.addressbook.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RemindDao {

    // 查询当前用户未来7天内的活跃提醒（包括生日、会议等）
    public List<Remind> getUpcomingReminders(int userId, int daysAhead) {
        List<Remind> list = new ArrayList<>();
        String sql = "SELECT * FROM remind WHERE user_id = ? AND is_active = 1 " +
                "AND remind_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL ? DAY) " +
                "ORDER BY remind_date, remind_time";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, daysAhead);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Remind r = new Remind();
                r.setId(rs.getInt("id"));
                r.setUserId(rs.getInt("user_id"));
                r.setTitle(rs.getString("title"));
                r.setRemindDate(rs.getDate("remind_date"));
                r.setRemindTime(rs.getTime("remind_time"));
                r.setType(rs.getString("type"));
                r.setRepeatType(rs.getString("repeat_type"));
                r.setActive(rs.getInt("is_active") == 1);
                r.setCreatedAt(rs.getString("created_at"));
                list.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}