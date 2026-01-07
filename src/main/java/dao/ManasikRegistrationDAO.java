package dao;

import model.ManasikRegistration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ManasikRegistrationDAO {

    // --- METHOD INSERT (Punya kamu sebelumnya - Tidak diubah) ---
    public void insert(ManasikRegistration m) throws Exception {

        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql =
            "INSERT INTO manasik_registration " +
            "(nama, email, no_hp, pilihan_manasik, service_id) " +
            "VALUES (?, ?, ?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, m.getNama());
        ps.setString(2, m.getEmail());
        ps.setString(3, m.getNoHp());
        ps.setString(4, m.getPilihanManasik());
        ps.setInt(5, m.getServiceId());

        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    // --- TAMBAHAN UNTUK ADMIN: Menampilkan Semua Data Manasik ---
    public List<ManasikRegistration> getAll() throws Exception {
        List<ManasikRegistration> list = new ArrayList<>();
        
        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql = "SELECT * FROM manasik_registration ORDER BY id DESC";
        Statement st = conn.createStatement();
        ResultSet rs = st.executeQuery(sql);

        while (rs.next()) {
            ManasikRegistration m = new ManasikRegistration();
            m.setId(rs.getInt("id"));
            m.setNama(rs.getString("nama"));
            m.setEmail(rs.getString("email"));
            m.setNoHp(rs.getString("no_hp"));
            m.setPilihanManasik(rs.getString("pilihan_manasik"));
            m.setServiceId(rs.getInt("service_id"));
            list.add(m);
        }

        rs.close();
        st.close();
        conn.close();
        return list;
    }

    // --- TAMBAHAN UNTUK ADMIN: Menghapus Data Manasik ---
    public boolean delete(int id) throws Exception {
        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql = "DELETE FROM manasik_registration WHERE id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        
        int rowAffected = ps.executeUpdate();
        
        ps.close();
        conn.close();
        
        return rowAffected > 0;
    }
    


public ManasikRegistration getById(int id) throws Exception {
    ManasikRegistration m = null;
    Class.forName("org.postgresql.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/haji_umroh_db", "postgres", "silvia"
    );

    String sql = "SELECT * FROM manasik_registration WHERE id = ?";
    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        m = new ManasikRegistration();
        m.setId(rs.getInt("id"));
        m.setNama(rs.getString("nama"));
        m.setEmail(rs.getString("email"));
        m.setNoHp(rs.getString("no_hp"));
        m.setPilihanManasik(rs.getString("pilihan_manasik"));
        m.setServiceId(rs.getInt("service_id"));
    }

    rs.close();
    ps.close();
    conn.close();
    return m;
}


public boolean update(ManasikRegistration m) throws Exception {
    Class.forName("org.postgresql.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/haji_umroh_db", "postgres", "silvia"
    );

    String sql = "UPDATE manasik_registration SET nama=?, email=?, no_hp=?, pilihan_manasik=? WHERE id=?";
    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setString(1, m.getNama());
    ps.setString(2, m.getEmail());
    ps.setString(3, m.getNoHp());
    ps.setString(4, m.getPilihanManasik());
    ps.setInt(5, m.getId());

    int row = ps.executeUpdate();
    ps.close();
    conn.close();
    return row > 0;
}
}