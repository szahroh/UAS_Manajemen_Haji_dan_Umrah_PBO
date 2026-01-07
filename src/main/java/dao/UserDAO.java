package dao;

import util.KoneksiDB;
import model.User;
import java.sql.*;

public class UserDAO {

   
    public User login(String email, String password) {
        User user = null;

        String sql = "SELECT id, nama, email, role FROM users WHERE email = ? AND password = ?";

        try (Connection conn = KoneksiDB.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setNama(rs.getString("nama"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return user;
    }

  
    public User loginByEmail(String email, String password) {
        return login(email, password);
    }

 
    public boolean register(User user) {

        String sql = "INSERT INTO users (nama, email, password, role) VALUES (?, ?, ?, ?)";

        try (Connection conn = KoneksiDB.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getNama());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword()); // masih plain text (sesuai data kamu)
            ps.setString(4, "user"); // default role

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

   
    public boolean emailExists(String email) {

        String sql = "SELECT id FROM users WHERE email = ?";

        try (Connection conn = KoneksiDB.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
