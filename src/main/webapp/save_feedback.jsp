<%@ page import="java.io.*, javax.xml.parsers.*, org.w3c.dom.*, javax.xml.transform.*, javax.xml.transform.dom.DOMSource, javax.xml.transform.stream.StreamResult" %>
<%@ page contentType="application/json;charset=UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String rating = request.getParameter("rating");
    String comment = request.getParameter("comment");

    // Simple function to escape JSON special chars
    java.util.function.Function<String,String> safe = (str) -> {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                  .replace("\"", "\\\"")
                  .replace("\n", "\\n")
                  .replace("\r", "");
    };

    // Validate input
    if (name != null && !name.trim().isEmpty() &&
        email != null && !email.trim().isEmpty() &&
        rating != null && !rating.trim().isEmpty() &&
        comment != null && !comment.trim().isEmpty()) {

        try {
            String filePath = application.getRealPath("/") + "feedback.xml";
            File xmlFile = new File(filePath);

            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc;

            if (xmlFile.exists()) {
                doc = builder.parse(xmlFile);
            } else {
                doc = builder.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            Element root = doc.getDocumentElement();
            Element entry = doc.createElement("entry");

            Element n = doc.createElement("name");
            n.setTextContent(name);
            entry.appendChild(n);

            Element e = doc.createElement("email");
            e.setTextContent(email);
            entry.appendChild(e);

            Element r = doc.createElement("rating");
            r.setTextContent(rating);
            entry.appendChild(r);

            Element c = doc.createElement("comment");
            c.setTextContent(comment);
            entry.appendChild(c);

            root.appendChild(entry);

            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer t = tf.newTransformer();
            t.setOutputProperty(javax.xml.transform.OutputKeys.INDENT, "yes");
            t.transform(new DOMSource(doc), new StreamResult(xmlFile));

            // Decide status/class based on rating
            String status = Integer.parseInt(rating) >= 5 ? "Positive" : "Negative";
            String cls = Integer.parseInt(rating) >= 5 ? "positive-row" : "negative-row";

            // Send JSON response
            out.print("{");
            out.print("\"name\":\"" + safe.apply(name) + "\",");
            out.print("\"email\":\"" + safe.apply(email) + "\",");
            out.print("\"rating\":\"" + safe.apply(rating) + "\",");
            out.print("\"comment\":\"" + safe.apply(comment) + "\",");
            out.print("\"status\":\"" + safe.apply(status) + "\",");
            out.print("\"cls\":\"" + safe.apply(cls) + "\"");
            out.print("}");
        } catch (Exception ex) {
            out.print("{\"error\":\"" + safe.apply(ex.getMessage()) + "\"}");
        }
    } else {
        out.print("{\"error\":\"Invalid input, nothing saved.\"}");
    }
%>
