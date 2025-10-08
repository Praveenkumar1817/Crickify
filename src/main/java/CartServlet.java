import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        loadCart(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = (Integer) request.getSession().getAttribute("userId"); 
        String action = request.getParameter("action");

        try {
            String url = "jdbc:mysql://localhost:3306/cricket_shop";
            String username = "root";
            String password = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            if ("add".equals(action)) {
                String product = request.getParameter("product");
                int price = Integer.parseInt(request.getParameter("price"));

                // Insert or update quantity if item exists
                String sql = "INSERT INTO cart (user_id, item_name, price, quantity) VALUES (?, ?, ?, 1) " +
                             "ON DUPLICATE KEY UPDATE quantity = quantity + 1";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setString(2, product);
                ps.setInt(3, price);
                ps.executeUpdate();
                ps.close();
            }
            else if ("order".equals(action)) {
                // Place order = clear cart
                String sql = "DELETE FROM cart WHERE user_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.executeUpdate();
                ps.close();
            }
            else if ("remove".equals(action)) {
                String product = request.getParameter("product");
                String sql = "DELETE FROM cart WHERE user_id=? AND item_name=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setString(2, product);
                ps.executeUpdate();
                ps.close();
            }


            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("cart");
    }

    private void loadCart(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = (Integer) request.getSession().getAttribute("userId");
        List<String> items = new ArrayList<>();
        List<Integer> prices = new ArrayList<>();
        List<Integer> quantities = new ArrayList<>();

        try {
            String url = "jdbc:mysql://localhost:3306/cricket_shop";
            String username = "root";
            String password = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            String sql = "SELECT item_name, price, quantity FROM cart WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                items.add(rs.getString("item_name"));
                prices.add(rs.getInt("price"));
                quantities.add(rs.getInt("quantity"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("items", items);
        request.setAttribute("prices", prices);
        request.setAttribute("quantities", quantities);

        RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
        rd.forward(request, response);
    }
}
