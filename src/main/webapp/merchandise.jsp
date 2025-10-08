<%@ page import="java.io.*, javax.xml.parsers.*, org.w3c.dom.*, javax.xml.transform.*, javax.xml.transform.dom.DOMSource, javax.xml.transform.stream.StreamResult" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Cricket Merchandise</title>
    <style>
    	body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f9f9f9;
            color: #333;
        }

        header {
            background: #1a73e8;
            color: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        nav a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
            font-weight: bold;
        }

        nav a:hover {
            text-decoration: underline;
        }

        main {
            padding: 40px;
        }

        main h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 26px;
            color: #222;
        }

        .products {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .product {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 20px;
            text-align: center;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .product:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
        }

        .product img {
            width: 100%;
            max-width: 180px;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .product p {
            font-size: 16px;
            margin: 10px 0;
            font-weight: 500;
        }

        button {
            background: #1a73e8;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            transition: background 0.3s;
        }

        button:hover {
            background: #155ab6;
        }
       <h2>Available Products</h2>
        <div class="products">

            <div class="product">
                <img src="images/jersey1.jpg" alt="India Jersey">
                <p>India Team Jersey - ₹999</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="India Team Jersey">
                    <input type="hidden" name="price" value="999">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/jersey2.jpg" alt="RCB Jersey">
                <p>RCB Jersey - ₹899</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="RCB Jersey">
                    <input type="hidden" name="price" value="899">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/cap.jpg" alt="Cap">
                <p>Cricket Cap - ₹299</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="Cap">
                    <input type="hidden" name="price" value="299">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/bat.jpg" alt="Bat">
                <p>Cricket Bat - ₹1499</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="Bat">
                    <input type="hidden" name="price" value="1499">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

        </div>
        form {
            margin: 30px auto;
            width: 60%;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        form input, form textarea, form select {
            width: 100%;
            margin: 10px 0;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        form button {
            background: #1a73e8;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .feedback-table {
            margin: 30px auto;
            width: 80%;
            border-collapse: collapse;
        }
        .feedback-table th, .feedback-table td {
            border: 1px solid #aaa;
            padding: 8px;
            text-align: center;
        }
        .good { background: #d4f8d4; }
        .bad { background: #f8d4d4; }
    </style>
</head>
<body>
<header>
    <h1>🏏 Cricket Merchandise</h1>
    <nav>
        <a href="index.html">Home</a>
        <a href="cart">Cart</a>
        <a href="myorders">My Orders</a>
    </nav>
</header>

<main>
   <h2>Available Products</h2>
        <div class="products">

            <div class="product">
                <img src="images/jersey1.jpg" alt="India Jersey">
                <p>India Team Jersey - ₹999</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="India Team Jersey">
                    <input type="hidden" name="price" value="999">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/jersey2.jpg" alt="RCB Jersey">
                <p>RCB Jersey - ₹899</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="RCB Jersey">
                    <input type="hidden" name="price" value="899">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/cap.jpg" alt="Cap">
                <p>Cricket Cap - ₹299</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="Cap">
                    <input type="hidden" name="price" value="299">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

            <div class="product">
                <img src="images/bat.jpg" alt="Bat">
                <p>Cricket Bat - ₹1499</p>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="product" value="Bat">
                    <input type="hidden" name="price" value="1499">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>

        </div>

    <h2>Give Us Your Feedback</h2>
    <form method="post">
        <input type="text" name="name" 
       value="<%= (session.getAttribute("username") != null) ? session.getAttribute("username") : "" %>" 
   		>
        <input type="email" name="email" placeholder="Your Email" required>
        <select name="rating" required>
            <option value="">-- Rating (1-10) --</option>
            <%
                for(int i=1;i<=10;i++){ %>
                <option value="<%=i%>"><%=i%></option>
            <% } %>
        </select>
        <textarea name="comment" placeholder="Your Comment" rows="3" required></textarea>
        <button type="submit" name="submitFeedback">Submit Feedback</button>
    </form>

    <h2>Previous Feedback</h2>
    <table class="feedback-table">
        <tr>
            <th>Name</th><th>Email</th><th>Rating</th><th>Comment</th><th>Status</th>
        </tr>
        <%
            String filePath = application.getRealPath("feedback.xml");
            File xmlFile = new File(filePath);

            if(request.getParameter("submitFeedback") != null){
                // Save new feedback
                try {
                    DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
                    DocumentBuilder db = dbf.newDocumentBuilder();
                    Document doc;

                    if(xmlFile.exists()){
                        doc = db.parse(xmlFile);
                    } else {
                        doc = db.newDocument();
                        Element root = doc.createElement("feedbacks");
                        doc.appendChild(root);
                    }

                    Element root = doc.getDocumentElement();
                    Element entry = doc.createElement("entry");

                    Element n = doc.createElement("name");
                    n.setTextContent(request.getParameter("name"));
                    entry.appendChild(n);

                    Element e = doc.createElement("email");
                    e.setTextContent(request.getParameter("email"));
                    entry.appendChild(e);

                    Element r = doc.createElement("rating");
                    r.setTextContent(request.getParameter("rating"));
                    entry.appendChild(r);

                    Element c = doc.createElement("comment");
                    c.setTextContent(request.getParameter("comment"));
                    entry.appendChild(c);

                    root.appendChild(entry);

                    TransformerFactory tf = TransformerFactory.newInstance();
                    Transformer t = tf.newTransformer();
                    t.setOutputProperty(OutputKeys.INDENT, "yes");
                    t.transform(new DOMSource(doc), new StreamResult(xmlFile));
                } catch(Exception ex){ out.println("Error saving feedback: "+ex); }
            }

            // Display feedback
            if(xmlFile.exists()){
                try {
                    DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
                    DocumentBuilder db = dbf.newDocumentBuilder();
                    Document doc = db.parse(xmlFile);
                    NodeList list = doc.getElementsByTagName("entry");

                    for(int i=0; i<list.getLength(); i++){
                        Element entry = (Element) list.item(i);
                        String name = entry.getElementsByTagName("name").item(0).getTextContent();
                        String email = entry.getElementsByTagName("email").item(0).getTextContent();
                        String rating = entry.getElementsByTagName("rating").item(0).getTextContent();
                        String comment = entry.getElementsByTagName("comment").item(0).getTextContent();


                        int rVal = 0; 

                        if(rating != null && !rating.trim().isEmpty()){
                            try {
                                rVal = Integer.parseInt(rating.trim());
                            } catch(NumberFormatException nfe) {
                                rVal = 0; // fallback if invalid value
                            }
                        }

                        String cls = (rVal >= 6) ? "good" : "bad";
                        String status = (rVal >= 6) ? "Good Review " : "Bad Review ";
        %>
        <tr class="<%=cls%>">
            <td><%=name%></td>
            <td><%=email%></td>
            <td><%=rating%></td>
            <td><%=comment%></td>
            <td><%=status%></td>
        </tr>
        <%
                    }
                } catch(Exception ex){ out.println("Error reading feedback: "+ex); }
            }
        %>
    </table>
</main>
</body>
</html>
