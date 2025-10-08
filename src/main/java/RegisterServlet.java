import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.*;
import javax.servlet.*;

public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {

            // 1. Check if email already exists
            String checkSql = "SELECT id FROM users WHERE email=?";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setString(1, email);
                try (ResultSet rs = checkStmt.executeQuery()) {
                    if (rs.next()) {
                        out.println("<h2>Email already registered!</h2>");
                        out.println("<a href='register.jsp'>Go Back</a>");
                        return; // stop further execution
                    }
                }
            }

            // 2. Insert new user
            String sql = "INSERT INTO users(username,email,password) VALUES(?,?,?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, username);
                ps.setString(2, email);
                ps.setString(3, password);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    out.println("<h2>Registration Successful!</h2>");
                    out.println("<a href='login.jsp'>Go to Login</a>");
                } else {
                    out.println("<h2>Registration Failed. Try again!</h2>");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h2>Server Error. Please try again later.</h2>");
            out.println("<a href='login.jsp'>Go to Login</a>");
        }
    }
}
