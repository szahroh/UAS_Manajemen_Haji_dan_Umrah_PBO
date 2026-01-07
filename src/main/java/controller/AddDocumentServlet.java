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
import jakarta.servlet.http.*;
import java.io.IOException;

public class AddDocumentServlet extends HttpServlet {

   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("tambah_dokumen.jsp").forward(request, response);
    }

   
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
            d.setServiceId(4); 

            DocumentServiceDAO dao = new DocumentServiceDAO();
            dao.insert(d);

            
            response.sendRedirect("admin-dashboard?status=success_add");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        }
    }
}