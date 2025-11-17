package exple1.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LotteryDAO {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/lottery_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";
    
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver not found", e);
        }
    }
    
    public void saveWinner(String nom, double montant) throws SQLException {
        String sql = "INSERT INTO lottery_winners (nom, montant) VALUES (?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, nom);
            stmt.setDouble(2, montant);
            stmt.executeUpdate();
        }
    }
    
    public List<LotteryWinner> getWinnersByName(String nom) throws SQLException {
        String sql = "SELECT * FROM lottery_winners WHERE nom = ? ORDER BY date_gain DESC";
        List<LotteryWinner> winners = new ArrayList<>();
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, nom);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                LotteryWinner winner = new LotteryWinner();
                winner.setId(rs.getInt("id"));
                winner.setNom(rs.getString("nom"));
                winner.setMontant(rs.getDouble("montant"));
                winner.setDateGain(rs.getTimestamp("date_gain"));
                winners.add(winner);
            }
        }
        return winners;
    }
    
    public double getTotalWinnings(String nom) throws SQLException {
        String sql = "SELECT SUM(montant) as total FROM lottery_winners WHERE nom = ?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, nom);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble("total");
            }
        }
        return 0.0;
    }
    
    public List<LotteryWinner> getAllWinners() throws SQLException {
        String sql = "SELECT * FROM lottery_winners ORDER BY date_gain DESC LIMIT 100";
        List<LotteryWinner> winners = new ArrayList<>();
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                LotteryWinner winner = new LotteryWinner();
                winner.setId(rs.getInt("id"));
                winner.setNom(rs.getString("nom"));
                winner.setMontant(rs.getDouble("montant"));
                winner.setDateGain(rs.getTimestamp("date_gain"));
                winners.add(winner);
            }
        }
        return winners;
    }
}
