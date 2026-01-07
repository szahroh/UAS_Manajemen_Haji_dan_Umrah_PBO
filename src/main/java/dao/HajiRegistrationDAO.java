package dao;

import model.HajiRegistration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HajiRegistrationDAO {
    private final String DB_URL = "jdbc:postgresql://localhost:5432/haji_umroh_db";
    private final String DB_USER = "postgres";
    private final String DB_PASS = "silvia";

    private Connection getConnection() throws Exception {
        Class.forName("org.postgresql.Driver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

   
    public void insert(HajiRegistration haji) throws Exception {
        String sql = "INSERT INTO haji_registration (nama, email, no_hp, jenis_kelamin, tanggal_keberangkatan, alamat, service_id) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setString(1, haji.getNama());
            ps.setString(2, haji.getEmail());
            ps.setString(3, haji.getNoHp());
            ps.setString(4, haji.getJenisKelamin());
            ps.setDate(5, haji.getTanggalKeberangkatan());
            ps.setString(6, haji.getAlamat());
            ps.setInt(7, haji.getServiceId());
            
            ps.executeUpdate();
        }
    }

  
    public List<HajiRegistration> getAll() throws Exception {
        List<HajiRegistration> list = new ArrayList<>();
        String sql = "SELECT * FROM haji_registration ORDER BY id DESC";
        
        
        try (Connection conn = getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                HajiRegistration h = new HajiRegistration();
                

                h.setId(rs.getInt("id")); 
                
                h.setNama(rs.getString("nama"));
                h.setEmail(rs.getString("email"));
                h.setNoHp(rs.getString("no_hp")); // Sesuai kolom no_hp di screenshot
                h.setJenisKelamin(rs.getString("jenis_kelamin"));
                h.setTanggalKeberangkatan(rs.getDate("tanggal_keberangkatan"));
                h.setAlamat(rs.getString("alamat"));
                h.setServiceId(rs.getInt("service_id"));
                
                list.add(h);
            }
        }
        return list;
    }

   
    public boolean delete(int id) throws Exception {
        String sql = "DELETE FROM haji_registration WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
    


public HajiRegistration getById(int id) throws Exception {
    HajiRegistration h = null;
    String sql = "SELECT * FROM haji_registration WHERE id = ?";
    
    try (Connection conn = getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                h = new HajiRegistration();
                h.setId(rs.getInt("id"));
                h.setNama(rs.getString("nama"));
                h.setEmail(rs.getString("email"));
                h.setNoHp(rs.getString("no_hp"));
                h.setJenisKelamin(rs.getString("jenis_kelamin"));
                h.setTanggalKeberangkatan(rs.getDate("tanggal_keberangkatan"));
                h.setAlamat(rs.getString("alamat"));
                h.setServiceId(rs.getInt("service_id"));
            }
        }
    }
    return h;
}


public boolean update(HajiRegistration haji) throws Exception {
    String sql = "UPDATE haji_registration SET nama=?, email=?, no_hp=?, jenis_kelamin=?, tanggal_keberangkatan=?, alamat=? WHERE id=?";
    
    try (Connection conn = getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, haji.getNama());
        ps.setString(2, haji.getEmail());
        ps.setString(3, haji.getNoHp());
        ps.setString(4, haji.getJenisKelamin());
        ps.setDate(5, haji.getTanggalKeberangkatan());
        ps.setString(6, haji.getAlamat());
        ps.setInt(7, haji.getId());
        
        return ps.executeUpdate() > 0;
    }
}
}