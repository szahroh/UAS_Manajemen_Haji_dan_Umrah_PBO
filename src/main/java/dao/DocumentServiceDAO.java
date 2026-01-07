package dao;

import model.DocumentService;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DocumentServiceDAO {

    
    public void insert(DocumentService d) throws Exception {

        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql =
            "INSERT INTO document_service " +
            "(nama, email, no_hp, jenis_dokumen, keterangan, service_id) " +
            "VALUES (?, ?, ?, ?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, d.getNama());
        ps.setString(2, d.getEmail());
        ps.setString(3, d.getNoHp());
        ps.setString(4, d.getJenisDokumen());
        ps.setString(5, d.getKeterangan());
        ps.setInt(6, d.getServiceId());

        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    
    public List<DocumentService> getAll() throws Exception {
        List<DocumentService> list = new ArrayList<>();

        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql = "SELECT * FROM document_service ORDER BY id DESC";
        Statement st = conn.createStatement();
        ResultSet rs = st.executeQuery(sql);

        while (rs.next()) {
            DocumentService d = new DocumentService();
            d.setId(rs.getInt("id"));
            d.setNama(rs.getString("nama"));
            d.setEmail(rs.getString("email"));
            d.setNoHp(rs.getString("no_hp"));
            d.setJenisDokumen(rs.getString("jenis_dokumen"));
            d.setKeterangan(rs.getString("keterangan"));
            d.setServiceId(rs.getInt("service_id"));
            list.add(d);
        }

        rs.close();
        st.close();
        conn.close();
        return list;
    }

   
    public boolean delete(int id) throws Exception {
        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/haji_umroh_db",
            "postgres",
            "silvia"
        );

        String sql = "DELETE FROM document_service WHERE id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);

        int rowsAffected = ps.executeUpdate();
        ps.close();
        conn.close();

        return rowsAffected > 0;
    }
    


public DocumentService getById(int id) throws Exception {
    DocumentService d = null;
    Class.forName("org.postgresql.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/haji_umroh_db", "postgres", "silvia"
    );

    String sql = "SELECT * FROM document_service WHERE id = ?";
    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        d = new DocumentService();
        d.setId(rs.getInt("id"));
        d.setNama(rs.getString("nama"));
        d.setEmail(rs.getString("email"));
        d.setNoHp(rs.getString("no_hp"));
        d.setJenisDokumen(rs.getString("jenis_dokumen"));
        d.setKeterangan(rs.getString("keterangan"));
        d.setServiceId(rs.getInt("service_id"));
    }

    rs.close();
    ps.close();
    conn.close();
    return d;
}


public boolean update(DocumentService d) throws Exception {
    Class.forName("org.postgresql.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/haji_umroh_db", "postgres", "silvia"
    );

    String sql = "UPDATE document_service SET nama=?, email=?, no_hp=?, jenis_dokumen=?, keterangan=? WHERE id=?";
    PreparedStatement ps = conn.prepareStatement(sql);
    ps.setString(1, d.getNama());
    ps.setString(2, d.getEmail());
    ps.setString(3, d.getNoHp());
    ps.setString(4, d.getJenisDokumen());
    ps.setString(5, d.getKeterangan());
    ps.setInt(6, d.getId());

    int row = ps.executeUpdate();
    ps.close();
    conn.close();
    return row > 0;
}
}