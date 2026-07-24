package com.voting.dao;

import com.voting.model.Candidate;
import com.voting.util.DBConnection;
import java.sql.*;
import java.util.*;

public class CandidateDAO {

    public boolean apply(Candidate ca) {
        String sql = "INSERT INTO candidates (user_id,election_id,party,description,status) VALUES (?,?,?,?,'pending')";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, ca.getUserId()); ps.setInt(2, ca.getElectionId());
            ps.setString(3, ca.getParty()); ps.setString(4, ca.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean alreadyApplied(int userId, int electionId) {
        String sql = "SELECT id FROM candidates WHERE user_id=? AND election_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, electionId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public List<Candidate> getByElection(int electionId) {
        List<Candidate> list = new ArrayList<>();
        String sql = "SELECT ca.*, u.name as user_name, e.title as election_title, " +
                     "(SELECT COUNT(*) FROM votes v WHERE v.candidate_id=ca.id) as vote_count " +
                     "FROM candidates ca " +
                     "JOIN users u ON ca.user_id=u.id " +
                     "JOIN elections e ON ca.election_id=e.id " +
                     "WHERE ca.election_id=? AND ca.status='approved'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, electionId); ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Candidate> getAll() {
        List<Candidate> list = new ArrayList<>();
        String sql = "SELECT ca.*, u.name as user_name, e.title as election_title, " +
                     "(SELECT COUNT(*) FROM votes v WHERE v.candidate_id=ca.id) as vote_count " +
                     "FROM candidates ca " +
                     "JOIN users u ON ca.user_id=u.id " +
                     "JOIN elections e ON ca.election_id=e.id " +
                     "ORDER BY ca.created_at DESC";
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Candidate> getPending() {
        List<Candidate> list = new ArrayList<>();
        String sql = "SELECT ca.*, u.name as user_name, e.title as election_title, 0 as vote_count " +
                     "FROM candidates ca " +
                     "JOIN users u ON ca.user_id=u.id " +
                     "JOIN elections e ON ca.election_id=e.id " +
                     "WHERE ca.status='pending' ORDER BY ca.created_at";
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Candidate> getByUser(int userId) {
        List<Candidate> list = new ArrayList<>();
        String sql = "SELECT ca.*, u.name as user_name, e.title as election_title, " +
                     "(SELECT COUNT(*) FROM votes v WHERE v.candidate_id=ca.id) as vote_count " +
                     "FROM candidates ca " +
                     "JOIN users u ON ca.user_id=u.id " +
                     "JOIN elections e ON ca.election_id=e.id " +
                     "WHERE ca.user_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId); ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE candidates SET status=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status); ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM candidates WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Candidate map(ResultSet rs) throws SQLException {
        Candidate ca = new Candidate();
        ca.setId(rs.getInt("id")); ca.setUserId(rs.getInt("user_id"));
        ca.setElectionId(rs.getInt("election_id")); ca.setParty(rs.getString("party"));
        ca.setDescription(rs.getString("description")); ca.setStatus(rs.getString("status"));
        try { ca.setUserName(rs.getString("user_name")); } catch (SQLException ignored) {}
        try { ca.setElectionTitle(rs.getString("election_title")); } catch (SQLException ignored) {}
        try { ca.setVoteCount(rs.getInt("vote_count")); } catch (SQLException ignored) {}
        Timestamp ts = rs.getTimestamp("created_at"); if (ts != null) ca.setCreatedAt(ts.toLocalDateTime());
        return ca;
    }
}
