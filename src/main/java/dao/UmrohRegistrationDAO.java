package dao;

import model.UmrohRegistration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UmrohRegistrationDAO {
    private Connection connection;

    public UmrohRegistrationDAO(Connection connection) {
        this.connection = connection;
    }

    
    public boolean insert(UmrohRegistration registration) throws SQLException {
        String sql = "INSERT INTO umroh_registration " +
                     "(nama, email, no_hp, jenis_kelamin, tanggal_keberangkatan, alamat, service_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, registration.getNama());
            stmt.setString(2, registration.getEmail());
            stmt.setString(3, registration.getNoHP());
            stmt.setString(4, registration.getJenisKelamin());
            stmt.setDate(5, Date.valueOf(registration.getTanggalKeberangkatan()));
            stmt.setString(6, registration.getAlamat());
            stmt.setInt(7, registration.getServiceId());

            return stmt.executeUpdate() > 0;
        }
    }


    public List<UmrohRegistration> getAll() throws SQLException {
        List<UmrohRegistration> list = new ArrayList<>();
        String sql = "SELECT * FROM umroh_registration ORDER BY id DESC";

        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                UmrohRegistration u = new UmrohRegistration();
                u.setId(rs.getInt("id"));
                u.setNama(rs.getString("nama"));
                u.setEmail(rs.getString("email"));
                u.setNoHP(rs.getString("no_hp"));
                u.setJenisKelamin(rs.getString("jenis_kelamin"));
                u.setTanggalKeberangkatan(rs.getString("tanggal_keberangkatan"));
                u.setAlamat(rs.getString("alamat"));
                u.setServiceId(rs.getInt("service_id"));
                list.add(u);
            }
        }
        return list;
    }

 
    public UmrohRegistration getById(int id) throws SQLException {
        UmrohRegistration u = null;
        String sql = "SELECT * FROM umroh_registration WHERE id = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    u = new UmrohRegistration();
                    u.setId(rs.getInt("id"));
                    u.setNama(rs.getString("nama"));
                    u.setEmail(rs.getString("email"));
                    u.setNoHP(rs.getString("no_hp"));
                    u.setJenisKelamin(rs.getString("jenis_kelamin"));
                    u.setTanggalKeberangkatan(rs.getString("tanggal_keberangkatan"));
                    u.setAlamat(rs.getString("alamat"));
                    u.setServiceId(rs.getInt("service_id"));
                }
            }
        }
        return u;
    }


    public boolean update(UmrohRegistration u) throws SQLException {
        String sql = "UPDATE umroh_registration SET nama=?, email=?, no_hp=?, jenis_kelamin=?, " +
                     "tanggal_keberangkatan=?, alamat=? WHERE id=?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, u.getNama());
            stmt.setString(2, u.getEmail());
            stmt.setString(3, u.getNoHP());
            stmt.setString(4, u.getJenisKelamin());
           
            stmt.setDate(5, Date.valueOf(u.getTanggalKeberangkatan())); 
            stmt.setString(6, u.getAlamat());
            stmt.setInt(7, u.getId());

            return stmt.executeUpdate() > 0;
        }
    }


    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM umroh_registration WHERE id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
}