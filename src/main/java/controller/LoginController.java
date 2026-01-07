package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;


public class LoginController extends HttpServlet {

   @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String email = request.getParameter("email");
    String password = request.getParameter("password");

    UserDAO dao = new UserDAO();
    User user = dao.loginByEmail(email, password);

   
    if (user != null) {
        System.out.println("DEBUG: Login Berhasil!");
        System.out.println("DEBUG: Email: " + user.getEmail());
        System.out.println("DEBUG: Role di DB: [" + user.getRole() + "]");
    } else {
        System.out.println("DEBUG: Login GAGAL! User tidak ditemukan.");
    }
    // ------------------------------

    if (user != null) {
        HttpSession session = request.getSession();
        session.setAttribute("user", user);

      
        String contextPath = request.getContextPath();

      
        String role = (user.getRole() != null) ? user.getRole().trim() : "";

        if ("ADMIN".equalsIgnoreCase(role)) {
            System.out.println("DEBUG: Mengarahkan ke Dashboard Admin...");
            response.sendRedirect(contextPath + "/admin-dashboard"); 
        } else {
            System.out.println("DEBUG: Mengarahkan ke Index User...");
            response.sendRedirect(contextPath + "/index.jsp");
        }
    } else {
        response.sendRedirect("login.jsp?error=true");
    }
}
}