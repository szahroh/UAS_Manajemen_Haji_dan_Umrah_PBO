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
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;


public class HajiFurodaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HajiFurodaRegistration h = new HajiFurodaRegistration();
            h.setNama(request.getParameter("nama"));
            h.setEmail(request.getParameter("email"));
            h.setNoHp(request.getParameter("noHP"));
            h.setJenisKelamin(request.getParameter("jenisKelamin"));
            h.setTanggalKeberangkatan(
                Date.valueOf(request.getParameter("tanggalKeberangkatan"))
            );
            h.setAlamat(request.getParameter("alamat"));
            h.setPassportNumber(request.getParameter("passport"));
            h.setServiceId(3); // Haji Furoda

            HajiFurodaRegistrationDAO dao = new HajiFurodaRegistrationDAO();
            dao.insert(h);

            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
