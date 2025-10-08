import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/myorders")
public class MyOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = (Integer) request.getSession().getAttribute("userId");

        List<String> items = new ArrayList<>();
        List<Integer> prices = new ArrayList<>();
        List<Integer> quantities = new ArrayList<>();
        List<Timestamp> orderDates = new ArrayList<>();

        try {
            String url = "jdbc:mysql://localhost:3306/cricket_shop";
            String username = "root";
            String password = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            String sql = "SELECT item_name, price, quantity, order_date FROM orders WHERE user_id=? ORDER BY order_date DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                items.add(rs.getString("item_name"));
                prices.add(rs.getInt("price"));
                quantities.add(rs.getInt("quantity"));
                orderDates.add(rs.getTimestamp("order_date"));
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
        request.setAttribute("orderDates", orderDates);

        RequestDispatcher rd = request.getRequestDispatcher("myorders.jsp");
        rd.forward(request, response);
    }
}
