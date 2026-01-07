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

public class AddManasikServlet extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("tambah_manasik.jsp").forward(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ManasikRegistration m = new ManasikRegistration();
            m.setNama(request.getParameter("nama"));
            m.setEmail(request.getParameter("email"));
            m.setNoHp(request.getParameter("noHP"));
            m.setPilihanManasik(request.getParameter("pilihanManasik"));
            m.setServiceId(5);

            ManasikRegistrationDAO dao = new ManasikRegistrationDAO();
            dao.insert(m);

            
            response.sendRedirect("admin-dashboard?status=success_add");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }
}
