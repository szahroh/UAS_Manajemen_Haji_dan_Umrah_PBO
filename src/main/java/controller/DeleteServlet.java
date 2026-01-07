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
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
//

public class DeleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        
        String type = request.getParameter("type");
        String idString = request.getParameter("id");

        if (type == null || idString == null) {
            response.sendRedirect("admin-dashboard");
            return;
        }

        int id = Integer.parseInt(idString);
        Connection conn = null;

        try {
            // 3. LOGIC HAPUS BERDASARKAN TYPE
            switch (type) {
                case "haji":
                    new HajiRegistrationDAO().delete(id);
                    break;

                case "furoda":
                    new HajiFurodaRegistrationDAO().delete(id);
                    break;

                case "umroh":
                    
                    Class.forName("org.postgresql.Driver");
                    conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/haji_umroh_db", "postgres", "silvia");
                    UmrohRegistrationDAO umrohDAO = new UmrohRegistrationDAO(conn);
                    umrohDAO.delete(id);
                    break;

                case "manasik":
                    new ManasikRegistrationDAO().delete(id);
                    break;

                case "dokumen":
                    new DocumentServiceDAO().delete(id);
                    break;
            }

           
            response.sendRedirect("admin-dashboard?status=success_delete");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?status=error");
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (Exception e) {}
            }
        }
    }
}
