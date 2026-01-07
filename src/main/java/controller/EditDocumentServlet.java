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

public class EditDocumentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            DocumentService d = new DocumentServiceDAO().getById(id);
            
            if (d != null) {
                request.setAttribute("dokumen", d);
                request.getRequestDispatcher("edit_dokumen.jsp").forward(request, response);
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
            DocumentService d = new DocumentService();
            d.setId(Integer.parseInt(request.getParameter("id")));
            d.setNama(request.getParameter("nama"));
            d.setEmail(request.getParameter("email"));
            d.setNoHp(request.getParameter("noHP"));
            d.setJenisDokumen(request.getParameter("jenisDokumen"));
            d.setKeterangan(request.getParameter("keterangan"));

            if (new DocumentServiceDAO().update(d)) {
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