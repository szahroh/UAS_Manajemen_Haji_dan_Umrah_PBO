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

import dao.ManasikRegistrationDAO;
import model.ManasikRegistration;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;

public class EditManasikServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            ManasikRegistration m = new ManasikRegistrationDAO().getById(id);
            
            request.setAttribute("manasik", m);
            request.getRequestDispatcher("edit_manasik.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ManasikRegistration m = new ManasikRegistration();
            m.setId(Integer.parseInt(request.getParameter("id")));
            m.setNama(request.getParameter("nama"));
            m.setEmail(request.getParameter("email"));
            m.setNoHp(request.getParameter("noHP"));
            m.setPilihanManasik(request.getParameter("pilihanManasik"));

            if (new ManasikRegistrationDAO().update(m)) {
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