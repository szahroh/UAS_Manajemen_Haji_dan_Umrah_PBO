package dao;

import model.HajiFurodaRegistration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HajiFurodaRegistrationDAO {
    private final String DB_URL = "jdbc:postgresql://localhost:5432/haji_umroh_db";
    private final String DB_USER = "postgres";
    private final String DB_PASS = "silvia";

    private Connection getConnection() throws Exception {
        Class.forName("org.postgresql.Driver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    
    public void insert(HajiFurodaRegistration h) throws Exception {
        String sql = "INSERT INTO haji_furoda_registration (nama, email, no_hp, jenis_kelamin, tanggal_keberangkatan, alamat, passport_number, service_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, h.getNama());
            ps.setString(2, h.getEmail());
            ps.setString(3, h.getNoHp());
            ps.setString(4, h.getJenisKelamin());
            ps.setDate(5, h.getTanggalKeberangkatan());
            ps.setString(6, h.getAlamat());
            ps.setString(7, h.getPassportNumber());
            ps.setInt(8, h.getServiceId());
            ps.executeUpdate();
        }
    }

  
    public List<HajiFurodaRegistration> getAll() throws Exception {
        List<HajiFurodaRegistration> list = new ArrayList<>();
        String sql = "SELECT * FROM haji_furoda_registration ORDER BY id DESC";
        
        try (Connection conn = getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                HajiFurodaRegistration h = new HajiFurodaRegistration();
                
                
                h.setId(rs.getInt("id")); 
                
                h.setNama(rs.getString("nama"));
                h.setEmail(rs.getString("email"));
                h.setNoHp(rs.getString("no_hp")); // Sesuai kolom no_hp di tabel
                h.setJenisKelamin(rs.getString("jenis_kelamin"));
                h.setTanggalKeberangkatan(rs.getDate("tanggal_keberangkatan"));
                h.setAlamat(rs.getString("alamat"));
                h.setPassportNumber(rs.getString("passport_number")); // Sesuai kolom passport_number
                h.setServiceId(rs.getInt("service_id"));
                
                list.add(h);
            }
        }
        return list;
    }

   
    public boolean delete(int id) throws Exception {
        String sql = "DELETE FROM haji_furoda_registration WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
 


public HajiFurodaRegistration getById(int id) throws Exception {
    HajiFurodaRegistration h = null;
    String sql = "SELECT * FROM haji_furoda_registration WHERE id = ?";
    
    try (Connection conn = getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                h = new HajiFurodaRegistration();
                h.setId(rs.getInt("id"));
                h.setNama(rs.getString("nama"));
                h.setEmail(rs.getString("email"));
                h.setNoHp(rs.getString("no_hp"));
                h.setJenisKelamin(rs.getString("jenis_kelamin"));
                h.setTanggalKeberangkatan(rs.getDate("tanggal_keberangkatan"));
                h.setAlamat(rs.getString("alamat"));
                h.setPassportNumber(rs.getString("passport_number"));
                h.setServiceId(rs.getInt("service_id"));
            }
        }
    }
    return h;
}


public boolean update(HajiFurodaRegistration h) throws Exception {
    String sql = "UPDATE haji_furoda_registration SET nama=?, email=?, no_hp=?, jenis_kelamin=?, "
               + "tanggal_keberangkatan=?, alamat=?, passport_number=? WHERE id=?";
    
    try (Connection conn = getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, h.getNama());
        ps.setString(2, h.getEmail());
        ps.setString(3, h.getNoHp());
        ps.setString(4, h.getJenisKelamin());
        ps.setDate(5, h.getTanggalKeberangkatan());
        ps.setString(6, h.getAlamat());
        ps.setString(7, h.getPassportNumber());
        ps.setInt(8, h.getId());
        
        return ps.executeUpdate() > 0;
    }
}
}