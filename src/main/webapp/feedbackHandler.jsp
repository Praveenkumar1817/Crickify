<%@ page import="java.io.*, javax.xml.parsers.*, org.w3c.dom.*, javax.xml.transform.*, javax.xml.transform.dom.DOMSource, javax.xml.transform.stream.StreamResult" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String filePath = application.getRealPath("feedback.xml");
    File xmlFile = new File(filePath);

    // Save feedback if POST
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc;

            if (xmlFile.exists()) {
                doc = db.parse(xmlFile);
            } else {
                doc = db.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            String name = request.getParameter("name") != null ? request.getParameter("name").trim() : "";
            String email = request.getParameter("email") != null ? request.getParameter("email").trim() : "";
            String rating = request.getParameter("rating") != null ? request.getParameter("rating").trim() : "";
            String comment = request.getParameter("comment") != null ? request.getParameter("comment").trim() : "";

            if (!name.isEmpty() && !email.isEmpty() && !rating.isEmpty() && !comment.isEmpty()) {
                Element root = doc.getDocumentElement();
                Element entry = doc.createElement("entry");

                Element n = doc.createElement("name");
                n.appendChild(doc.createTextNode(name));
                entry.appendChild(n);

                Element e = doc.createElement("email");
                e.appendChild(doc.createTextNode(email));
                entry.appendChild(e);

                Element r = doc.createElement("rating");
                r.appendChild(doc.createTextNode(rating));
                entry.appendChild(r);

                Element c = doc.createElement("comment");
                c.appendChild(doc.createTextNode(comment));
                entry.appendChild(c);

                root.appendChild(entry);

                TransformerFactory tf = TransformerFactory.newInstance();
                Transformer t = tf.newTransformer();
                t.setOutputProperty(OutputKeys.INDENT, "yes");
                t.transform(new DOMSource(doc), new StreamResult(xmlFile));
            }
        } catch (Exception ex) {
            out.println("<!-- Error saving feedback: " + ex + " -->");
        }
    }

    // Display feedback
    if (xmlFile.exists()) {
        try {
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(xmlFile);
            NodeList list = doc.getElementsByTagName("entry");

            for (int i = 0; i < list.getLength(); i++) {
                Element entry = (Element) list.item(i);

                String name = entry.getElementsByTagName("name").item(0).getTextContent();
                String email = entry.getElementsByTagName("email").item(0).getTextContent();
                String rating = entry.getElementsByTagName("rating").item(0).getTextContent();
                String comment = entry.getElementsByTagName("comment").item(0).getTextContent();

                int rVal = 0;
                try { rVal = Integer.parseInt(rating.trim()); } catch (Exception ignore) {}
                String cls = (rVal >= 6) ? "good" : "bad";
                String status = (rVal >= 6) ? "Good Review" : "Bad Review";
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
        } catch (Exception ex) {
            out.println("<!-- Error reading feedback: " + ex + " -->");
        }
    }
%>
