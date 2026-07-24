package com.voting.dao;

import com.voting.util.DBConnection;
import java.sql.*;

public class VoteDAO {

    public boolean cast(int userId, int electionId, int candidateId) {
        String sql = "INSERT INTO votes (user_id,election_id,candidate_id) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, electionId); ps.setInt(3, candidateId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean hasVoted(int userId, int electionId) {
        String sql = "SELECT id FROM votes WHERE user_id=? AND election_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, electionId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public int totalVotes(int electionId) {
        String sql = "SELECT COUNT(*) FROM votes WHERE election_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, electionId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}
