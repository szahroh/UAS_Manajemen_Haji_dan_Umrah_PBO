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

import dao.HajiRegistrationDAO;
import model.HajiRegistration;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;


public class EditHajiServlet extends HttpServlet {

   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
       
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            HajiRegistrationDAO dao = new HajiRegistrationDAO();
            HajiRegistration haji = dao.getById(id);

            if (haji != null) {
                request.setAttribute("haji", haji);
                request.getRequestDispatcher("edit_haji.jsp").forward(request, response);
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
            HajiRegistration h = new HajiRegistration();
            h.setId(Integer.parseInt(request.getParameter("id"))); // ID dari hidden input
            h.setNama(request.getParameter("nama"));
            h.setEmail(request.getParameter("email"));
            h.setNoHp(request.getParameter("noHP"));
            h.setJenisKelamin(request.getParameter("jenisKelamin"));
            h.setTanggalKeberangkatan(Date.valueOf(request.getParameter("tanggalKeberangkatan")));
            h.setAlamat(request.getParameter("alamat"));

            HajiRegistrationDAO dao = new HajiRegistrationDAO();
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
