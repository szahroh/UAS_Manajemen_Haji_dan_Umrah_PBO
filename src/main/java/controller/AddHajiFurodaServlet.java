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

import dao.HajiFurodaRegistrationDAO;
import model.HajiFurodaRegistration;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

public class AddHajiFurodaServlet extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("tambah_haji_furoda.jsp").forward(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HajiFurodaRegistration h = new HajiFurodaRegistration();
            h.setNama(request.getParameter("nama"));
            h.setEmail(request.getParameter("email"));
            h.setNoHp(request.getParameter("noHP"));
            h.setJenisKelamin(request.getParameter("jenisKelamin"));
            h.setTanggalKeberangkatan(Date.valueOf(request.getParameter("tanggalKeberangkatan")));
            h.setAlamat(request.getParameter("alamat"));
            h.setPassportNumber(request.getParameter("passport"));
            h.setServiceId(3); 

            HajiFurodaRegistrationDAO dao = new HajiFurodaRegistrationDAO();
            dao.insert(h);

            
            response.sendRedirect("admin-dashboard?status=success_add");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }
}