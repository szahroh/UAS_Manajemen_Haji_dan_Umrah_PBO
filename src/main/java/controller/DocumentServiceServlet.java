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

import dao.DocumentServiceDAO;
import model.DocumentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;


public class DocumentServiceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            DocumentService d = new DocumentService();
            d.setNama(request.getParameter("nama"));
            d.setEmail(request.getParameter("email"));
            d.setNoHp(request.getParameter("noHP"));
            d.setJenisDokumen(request.getParameter("jenisDokumen"));
            d.setKeterangan(request.getParameter("keterangan"));
            d.setServiceId(4); // Pengurusan Dokumen

            DocumentServiceDAO dao = new DocumentServiceDAO();
            dao.insert(d);

            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Gagal menyimpan data");
            request.getRequestDispatcher("pengurusan-dokumen.jsp")
                   .forward(request, response);
        }
    }
}

