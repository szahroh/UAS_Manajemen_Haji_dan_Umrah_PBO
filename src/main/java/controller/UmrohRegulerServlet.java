package controller;

import dao.UmrohRegistrationDAO;
import model.UmrohRegistration;
import util.KoneksiDB;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;


public class UmrohRegulerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection conn = null;
        
        try {
            
            String nama = request.getParameter("nama");
            String email = request.getParameter("email");
            String noHP = request.getParameter("noHP");
            String jenisKelamin = request.getParameter("jenisKelamin");
            String tanggal = request.getParameter("tanggalKeberangkatan");
            String alamat = request.getParameter("alamat");

          
            UmrohRegistration u = new UmrohRegistration();
            u.setNama(nama);
            u.setEmail(email);
            u.setNoHP(noHP);
            u.setJenisKelamin(jenisKelamin);
            u.setTanggalKeberangkatan(tanggal);
            u.setAlamat(alamat);
            u.setServiceId(1); 

            
            conn = KoneksiDB.getConnection();

          
            UmrohRegistrationDAO dao = new UmrohRegistrationDAO(conn);
            boolean success = dao.insert(u);

            
            if (success) {
                response.sendRedirect("success.jsp");
            } else {
                throw new SQLException("Gagal menyimpan data");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Gagal menyimpan data: " + e.getMessage());
            request.getRequestDispatcher("formUmroh.jsp").forward(request, response);
        } finally {
           
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}