<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.io.*,org.json.simple.*,org.json.simple.parser.*" %>

<%@include file="sd_header.jsp" %>
<%@page import="java.sql.*" %>
<body>
    <%
        response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        String name = (String) session.getAttribute("username");
        if (name == null) {
            response.sendRedirect("../login_page.jsp");
            return;
        }
    %>
    <%
        String courseId = request.getParameter("course_id");

        if (courseId == null) {
            out.println("<h3 style='color:red'>Course ID Missing!</h3>");
            return;
        }

        String filePath = application.getRealPath("/") + "tutorials.json";
        File file = new File(filePath);

        JSONArray tutorialList = new JSONArray();

        if (file.exists()) {
            try {
                JSONParser parser = new JSONParser();
                tutorialList = (JSONArray) parser.parse(new FileReader(file));
            } catch (Exception e) {
                out.println("<h3 style='color:red'>Error Reading JSON File</h3>");
            }
        } else {
            out.println("<h3 style='color:red'>tutorials.json File Not Found!</h3>");
        }
    %>

    <div class="row bg-dark p-2 pe-3 min-vh-100 h-100">
        <div class="col-lg-2 bg-dark text-white">
            <h4 class="text-white p-4 text-center">Tutorials</h4>
            <nav class="nav flex-column ps-3">

                <%
                    boolean hasTutorial = false;

                    for (Object obj : tutorialList) {
                        JSONObject tut = (JSONObject) obj;

                        if (tut.get("course_id") != null
                                && tut.get("course_id").toString().equals(courseId)) {

                            hasTutorial = true;
                %>

                <li class="nav-item">
                    <a class="nav-link text-white" href="tutorial.jsp?course_id=<%=courseId%>&id=<%=tut.get("id")%>">
                        <%= tut.get("title")%>
                    </a>
                </li>


                <%
                        }
                    }

                    if (!hasTutorial) {
                        out.println("<li>No Tutorials Found</li>");
                    }
                %>
                <li class="nav-item py-1">
                    <a class="nav-link text-white " href="../logout.jsp">
                        <i class="bi bi-box-arrow-right"></i>
                        <span>logout</span>
                    </a>
                </li>
            </nav>
        </div>

        <div class="col-lg-10 p-3 bg-white border rounded">

            <%
                String tutorialId = request.getParameter("id");

                if (tutorialId != null) {

                    boolean found = false;

                    for (Object obj : tutorialList) {
                        JSONObject tut = (JSONObject) obj;

                        if (tut.get("id") != null
                                && tut.get("id").toString().equals(tutorialId)) {

                            found = true;
            %>

            <h2><%= tut.get("title")%></h2>
            <hr>
            <p><%= tut.get("description")%></p>

            <hr>
            <h4 class="mt-4">Quiz</h4>

            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db", "root", "");

                    String qsql = "SELECT * FROM quiz WHERE tutorial_id=?";
                    ps = con.prepareStatement(qsql);
                    ps.setInt(1, Integer.parseInt(tutorialId));
                    rs = ps.executeQuery();

                    boolean hasQuiz = false;
            %>

            <form method="post" action="submit_quize.jsp">
                <input type="hidden" name="tutorial_id" value="<%=tutorialId%>">
                <input type="hidden" name="course_id" value="<%=courseId%>">

                <%
                    int i = 1;
                    while (rs.next()) {
                        hasQuiz = true;
                %>

                <div class="mb-3">
                    <p><b>Q<%=i++%>. <%= rs.getString("question")%></b></p>

                    <input type="radio" name="q<%=rs.getInt("quiz_id")%>" value="1"> 
                    <%=rs.getString("option1")%><br>

                    <input type="radio" name="q<%=rs.getInt("quiz_id")%>" value="2"> 
                    <%=rs.getString("option2")%><br>

                    <input type="radio" name="q<%=rs.getInt("quiz_id")%>" value="3"> 
                    <%=rs.getString("option3")%><br>

                    <input type="radio" name="q<%=rs.getInt("quiz_id")%>" value="4"> 
                    <%=rs.getString("option4")%>
                </div>

                <%
                    }
                    if (hasQuiz) {
                %>
                <button class="btn btn-success">Submit Quiz</button>
                <%
                    } else {
                        out.println("<p>No Quiz Available</p>");
                    }
                %>

            </form>

            <%
                } catch (Exception e) {
                    out.println(e);
                }
            %>

            <%
                    }
                }

                if (!found) {
                    out.println("<h4>Tutorial Not Found</h4>");
                }

            } else {
            %>

            <h3>Select a tutorial from sidebar</h3>

            <%
                }
            %>

        </div>

    </div>

</body>
</html>