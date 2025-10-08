<%@ page import="java.sql.*" %>
<%@ page contentType="text/plain;charset=UTF-8" %>
<%
String field = request.getParameter("field");
String value = request.getParameter("value") != null ? request.getParameter("value").trim() : "";
String message = "";

String dbUrl = "jdbc:mysql://localhost:3306/cricket_shop?useSSL=false&serverTimezone=UTC";
String dbUser = "root";
String dbPass = "root";

try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass)) {

    if ("name".equals(field)) {
        if (value.length() < 3) message = "Name must be at least 3 characters";
    } else if ("email".equals(field)) {
        if (!value.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            message = "Invalid email format";
        } else {
            try (PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE email=?")) {
                ps.setString(1, value);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) message = "Email already registered";
                }
            }
        }
    } else if ("password".equals(field)) {
        if (value.length() < 6) message = "Password must be at least 6 characters";
    }

} catch(Exception e) {
    // Generic error; no stack trace to client
    message = "Server error. Please try again.";
}

out.print(message);
%>
