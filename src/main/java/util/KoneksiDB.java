package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class KoneksiDB {

    private static final String URL  = "jdbc:postgresql://localhost:5432/haji_umroh_db";
    private static final String USER = "postgres";
    private static final String PASS = "silvia";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection(URL, USER, PASS);
            System.out.println("✅ Koneksi database berhasil");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("❌ Koneksi database gagal");
            e.printStackTrace();
        }
        return conn;
    }
}
