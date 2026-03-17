<%-- 
    Document   : teacher_dashboard
    Created on : 4 Jan 2026, 7:07:34 pm
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<jsp:include page="sd_header.jsp"/>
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
<body >
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db", "root", "");
            String sql = "select * from users where email=?";
            PreparedStatement prt = con.prepareStatement(sql);
            prt.setString(1, name);
            ResultSet rst = prt.executeQuery();
            PrintWriter pw = response.getWriter();
            while (rst.next()) {
                int s_id = rst.getInt("user_id");
                String sname = rst.getString("name");
    %>

    <div class="container-fluid dashboard-page p-3 pe-4" style="background-color: #1F3C88; height: 100%">
        <div class="row min-vh-100 h-100">
            <div class="col-lg-2">
                <div class="pb-4 p-3 text-center">
                    <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="avatar-image-large" style="border: 4px solid var(--white-color);border-radius: 100px;width: 80px; height: 80px; object-fit: cover;">
                    <p class="text-white pt-2"><%=sname%></p>
                    <a class="btn btn-outline-light" href="profile.jsp">view profile</a>
                </div>

                <nav class="nav ps-lg-3">
                    <ul class="nav flex-column ">
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="student_dashboard.jsp"> 
                                <i class="bi bi-grid-1x2-fill"></i> 
                                <span class="ps-2">dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="student_courses.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">All courses</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="leaderboard.jsp">
                                <i class="bi bi-trophy"></i>
                                <span class="ps-2">Leader board</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="all_test.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">test</span>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="practice.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">practice</span>
                            </a>
                        </li>



                        <li class="nav-item">
                            <a class="nav-link text-white " href="#">
                                <i class="bi bi-clipboard-data"></i>
                                <span class="ps-2">results</span>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-graph-up-arrow"></i>
                                <span class="ps-2">Your progress</span>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-heart-fill"></i>
                                <span class="ps-2">favourites</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-robot"></i>
                                <span class="ps-2">AI recommendations</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="../logout.jsp">
                                <i class="bi bi-box-arrow-right"></i>
                                <span>logout</span>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
            <div class="col-lg-10 bg-white rounded shadow dashboard-content" style="border-radius: var(--border-radius-large); ">



                <div class="container my-5">
                    <h3 class="fw-bold mb-4 text-center">Available Tests</h3>
                    <div class="text-center mb-4">
                        <button class="btn btn-outline-success btn-sm mx-1">All</button>
                        <button class="btn btn-outline-success btn-sm mx-1">MCQ</button>
                        <button class="btn btn-outline-success btn-sm mx-1">Practice</button>
                        <button class="btn btn-outline-success btn-sm mx-1">Final Exam</button>
                    </div>

                    <div class="row">
                        <%
                            String sql3 = "select * from test";
                            PreparedStatement prt3 = con.prepareStatement(sql3);
                            ResultSet rst3 = prt3.executeQuery();
                            int count = 0;
                            while (rst3.next()) {
                                count++;
                                int test_id = rst3.getInt("test_id");
                                int course_id = rst3.getInt("course_id");
                                String topic = rst3.getString("topic");
                                String duration = rst3.getString("duration");
                                int total_marks = rst3.getInt("total_marks");
                                String exam_type = rst3.getString("exam_type");
                                String date = rst3.getString("date");
                                int q_count = rst3.getInt("q_count");
                        %>

                        <div class="col-md-4 mb-4">
                            <div class="card shadow border-0 rounded-4 h-100">
                                <div class="card-body">
                                    <span class="badge bg-primary mb-2"><%=exam_type%></span>
                                    <h5 class="fw-bold"><%=topic%></h5>
                                    <p class="mb-1"><strong>Duration:</strong> <%=duration%></p>
                                    <p class="mb-1"><strong>Total Marks:</strong> <%=total_marks%></p>
                                    <p class="mb-3"><strong>Questions:</strong> <%=q_count%></p>
                                    <a class="btn btn-dark rounded w-100" href="test.jsp?test_id=<%=test_id%>">
                                        Start Test
                                    </a>
                                </div>
                            </div>
                        </div>
                        <%

                            if (count == 3) {
                        %>
                    </div>
                    <%
                            }
                        }
                    %>


                </div>



            </div>
        </div>
    </div>
    <%
            }
        } catch (Exception e) {
            PrintWriter pw = response.getWriter();
            pw.println(e.getMessage());
        }

    %>  
</body>
