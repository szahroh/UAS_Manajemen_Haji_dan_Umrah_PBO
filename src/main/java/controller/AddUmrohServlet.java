/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
//package controller;

/**
 *
 * @author Zahro
 */
package controller;

import dao.UmrohRegistrationDAO;
import model.UmrohRegistration;
import util.KoneksiDB;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

public class AddUmrohServlet extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("tambah_umroh.jsp").forward(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Connection conn = null;
        try {
            
            UmrohRegistration u = new UmrohRegistration();
            u.setNama(request.getParameter("nama"));
            u.setEmail(request.getParameter("email"));
            u.setNoHP(request.getParameter("noHP"));
            u.setJenisKelamin(request.getParameter("jenisKelamin"));
            u.setTanggalKeberangkatan(request.getParameter("tanggalKeberangkatan"));
            u.setAlamat(request.getParameter("alamat"));
            u.setServiceId(1); 

           
            conn = KoneksiDB.getConnection();
            UmrohRegistrationDAO dao = new UmrohRegistrationDAO(conn);
            
            boolean success = dao.insert(u);

            if (success) {
                response.sendRedirect("admin-dashboard?status=success_add");
            } else {
                throw new SQLException("Gagal menyimpan data ke database");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        } finally {
           
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
}
