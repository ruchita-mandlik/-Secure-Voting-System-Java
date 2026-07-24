package com.voting.dao;

import com.voting.model.Election;
import com.voting.util.DBConnection;
import java.sql.*;
import java.util.*;

public class ElectionDAO {

    public boolean create(Election e) {
        String sql = "INSERT INTO elections (title,description,start_date,end_date,status) VALUES (?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, e.getTitle()); ps.setString(2, e.getDescription());
            ps.setTimestamp(3, Timestamp.valueOf(e.getStartDate()));
            ps.setTimestamp(4, Timestamp.valueOf(e.getEndDate()));
            ps.setString(5, e.getStatus() != null ? e.getStatus() : "Upcoming");
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); return false; }
    }

    public Election findById(int id) {
        String sql = "SELECT * FROM elections WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id); ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<Election> getAll() {
        List<Election> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM elections ORDER BY created_at DESC")) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Election> getActive() {
        List<Election> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM elections WHERE status='Active' ORDER BY end_date")) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE elections SET status=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status); ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM elections WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Election map(ResultSet rs) throws SQLException {
        Election e = new Election();
        e.setId(rs.getInt("id")); e.setTitle(rs.getString("title"));
        e.setDescription(rs.getString("description")); e.setStatus(rs.getString("status"));
        Timestamp s = rs.getTimestamp("start_date"); if (s != null) e.setStartDate(s.toLocalDateTime());
        Timestamp en = rs.getTimestamp("end_date");  if (en != null) e.setEndDate(en.toLocalDateTime());
        Timestamp cr = rs.getTimestamp("created_at"); if (cr != null) e.setCreatedAt(cr.toLocalDateTime());
        return e;
    }
}
