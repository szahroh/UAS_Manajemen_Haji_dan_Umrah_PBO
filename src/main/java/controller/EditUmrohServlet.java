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
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

//@WebServlet("/edit-umroh")
public class EditUmrohServlet extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Connection conn = null;
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            conn = KoneksiDB.getConnection();
            UmrohRegistrationDAO dao = new UmrohRegistrationDAO(conn);
            
            UmrohRegistration u = dao.getById(id);
            
            if (u != null) {
                request.setAttribute("umroh", u);
                request.getRequestDispatcher("edit_umroh.jsp").forward(request, response);
            } else {
                response.sendRedirect("admin-dashboard?error=notfound");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?error=true");
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection conn = null;
        try {
           
            int id = Integer.parseInt(request.getParameter("id"));
            String nama = request.getParameter("nama");
            String email = request.getParameter("email");
            String noHP = request.getParameter("noHP");
            String jenisKelamin = request.getParameter("jenisKelamin");
            String tanggal = request.getParameter("tanggalKeberangkatan");
            String alamat = request.getParameter("alamat");

           
            UmrohRegistration u = new UmrohRegistration();
            u.setId(id);
            u.setNama(nama);
            u.setEmail(email);
            u.setNoHP(noHP);
            u.setJenisKelamin(jenisKelamin);
            u.setTanggalKeberangkatan(tanggal);
            u.setAlamat(alamat);

            conn = KoneksiDB.getConnection();
            UmrohRegistrationDAO dao = new UmrohRegistrationDAO(conn);
            
            boolean success = dao.update(u);

            if (success) {
                response.sendRedirect("admin-dashboard?status=success_update");
            } else {
                throw new SQLException("Gagal mengupdate data");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error_update");
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
}
