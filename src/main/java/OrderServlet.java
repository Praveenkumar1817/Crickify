import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = (Integer) request.getSession().getAttribute("userId");

        try {
            String url = "jdbc:mysql://localhost:3306/cricket_shop";
            String username = "root";
            String password = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            // 1. Get all cart items for this user
            String selectCart = "SELECT item_name, price, quantity FROM cart WHERE user_id=?";
            PreparedStatement psSelect = con.prepareStatement(selectCart);
            psSelect.setInt(1, userId);
            ResultSet rs = psSelect.executeQuery();

            // 2. Insert items into orders table
            String insertOrder = "INSERT INTO orders (user_id, item_name, price, quantity, order_date) VALUES (?, ?, ?, ?, NOW())";
            PreparedStatement psInsert = con.prepareStatement(insertOrder);

            while (rs.next()) {
                psInsert.setInt(1, userId);
                psInsert.setString(2, rs.getString("item_name"));
                psInsert.setInt(3, rs.getInt("price"));
                psInsert.setInt(4, rs.getInt("quantity"));
                psInsert.executeUpdate();
            }

            // 3. Clear the cart
            String clearCart = "DELETE FROM cart WHERE user_id=?";
            PreparedStatement psDelete = con.prepareStatement(clearCart);
            psDelete.setInt(1, userId);
            psDelete.executeUpdate();

            // Close resources
            rs.close();
            psSelect.close();
            psInsert.close();
            psDelete.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Redirect back to cart page (or confirmation page)
        response.sendRedirect("cart");
    }
}
