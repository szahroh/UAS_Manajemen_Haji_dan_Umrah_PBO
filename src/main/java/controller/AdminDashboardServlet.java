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

import dao.*;
import model.*;
import util.KoneksiDB; 
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.List;


public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            // Jika bukan admin atau belum login, tendang ke login.jsp
            response.sendRedirect("login.jsp");
            return;
        }

        Connection conn = null;

        try {
           

           
            HajiRegistrationDAO hajiDAO = new HajiRegistrationDAO();
            List<HajiRegistration> listHaji = hajiDAO.getAll();
            request.setAttribute("listHaji", listHaji);

            
            HajiFurodaRegistrationDAO furodaDAO = new HajiFurodaRegistrationDAO();
            List<HajiFurodaRegistration> listFuroda = furodaDAO.getAll();
            request.setAttribute("listFuroda", listFuroda);

          
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/haji_umroh_db", 
                "postgres", 
                "silvia"
            );
            UmrohRegistrationDAO umrohDAO = new UmrohRegistrationDAO(conn);
            List<UmrohRegistration> listUmroh = umrohDAO.getAll();
            request.setAttribute("listUmroh", listUmroh);

           
            ManasikRegistrationDAO manasikDAO = new ManasikRegistrationDAO();
            List<ManasikRegistration> listManasik = manasikDAO.getAll();
            request.setAttribute("listManasik", listManasik);

           
            DocumentServiceDAO docDAO = new DocumentServiceDAO();
            List<DocumentService> listDokumen = docDAO.getAll();
            request.setAttribute("listDokumen", listDokumen);

            
            request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);

       
} catch (Exception e) {
    e.printStackTrace(); 
    response.setContentType("text/html");
    response.getWriter().println("<h1>Ada Error di Database/DAO!</h1>");
    response.getWriter().println("<p>Pesan Error: <b>" + e.getMessage() + "</b></p>");
    response.getWriter().println("<hr><pre>");
    e.printStackTrace(response.getWriter()); 
    response.getWriter().println("</pre>");
}
    }
}