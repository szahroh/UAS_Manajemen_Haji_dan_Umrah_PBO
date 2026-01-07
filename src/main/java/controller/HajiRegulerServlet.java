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

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Date;
//

public class HajiRegulerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            
            HajiRegistration haji = new HajiRegistration();
            haji.setNama(request.getParameter("nama"));
            haji.setEmail(request.getParameter("email"));
            haji.setNoHp(request.getParameter("noHP"));
            haji.setJenisKelamin(request.getParameter("jenisKelamin"));
            haji.setTanggalKeberangkatan(
                    Date.valueOf(request.getParameter("tanggalKeberangkatan"))
            );
            haji.setAlamat(request.getParameter("alamat"));
            haji.setServiceId(2); 

           
            HajiRegistrationDAO dao = new HajiRegistrationDAO();
            dao.insert(haji);

            
            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Gagal menyimpan data");
            request.getRequestDispatcher("haji-reguler.jsp")
                   .forward(request, response);
        }
    }
}
