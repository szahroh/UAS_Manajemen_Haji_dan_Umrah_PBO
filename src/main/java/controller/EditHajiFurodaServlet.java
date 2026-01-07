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

public class EditHajiFurodaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            HajiFurodaRegistrationDAO dao = new HajiFurodaRegistrationDAO();
            HajiFurodaRegistration furoda = dao.getById(id);

            if (furoda != null) {
                request.setAttribute("furoda", furoda);
                request.getRequestDispatcher("edit_haji_furoda.jsp").forward(request, response);
            } else {
                response.sendRedirect("admin-dashboard?status=notfound");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HajiFurodaRegistration h = new HajiFurodaRegistration();
            h.setId(Integer.parseInt(request.getParameter("id")));
            h.setNama(request.getParameter("nama"));
            h.setEmail(request.getParameter("email"));
            h.setNoHp(request.getParameter("noHP"));
            h.setJenisKelamin(request.getParameter("jenisKelamin"));
            h.setTanggalKeberangkatan(Date.valueOf(request.getParameter("tanggalKeberangkatan")));
            h.setAlamat(request.getParameter("alamat"));
            h.setPassportNumber(request.getParameter("passport"));

            HajiFurodaRegistrationDAO dao = new HajiFurodaRegistrationDAO();
            if (dao.update(h)) {
                response.sendRedirect("admin-dashboard?status=success_update");
            } else {
                response.sendRedirect("admin-dashboard?status=error_update");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }
}
