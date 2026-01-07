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
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


public class ManasikServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
           
            ManasikRegistration m = new ManasikRegistration();
            m.setNama(request.getParameter("nama"));
            m.setEmail(request.getParameter("email"));
            m.setNoHp(request.getParameter("noHP"));
            m.setPilihanManasik(request.getParameter("pilihanManasik"));
            m.setServiceId(5); // MANASIK

            
            ManasikRegistrationDAO dao = new ManasikRegistrationDAO();
            dao.insert(m);

            
            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
