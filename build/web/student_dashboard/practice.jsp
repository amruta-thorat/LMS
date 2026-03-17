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
    String name=(String)session.getAttribute("username");
    if(name==null){
    response.sendRedirect("../login_page.jsp");
    return;
}
    %>
<body >
    <% 
         try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                          String sql="select * from users where email=?";
                          PreparedStatement prt=con.prepareStatement(sql);
                          prt.setString(1, name);
                          ResultSet rst=prt.executeQuery();
                          PrintWriter pw=response.getWriter();
                          while(rst.next()){
                          int s_id=rst.getInt("user_id");
                          String sname=rst.getString("name");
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
                <div class="container mt-4">

    <h3 class="mb-4">Practice Assignments</h3>

    <div class="row">

        <%
        PreparedStatement ps = con.prepareStatement("SELECT * FROM study_material");
        ResultSet rs = ps.executeQuery();

        while(rs.next()){

            String type = rs.getString("type");
        %>

        <div class="col-lg-6 mb-4">
            <div class="card shadow border-0">

                <div class="card-body">

                    <h5 class="card-title">
                        <%= rs.getString("title") %>
                    </h5>

                    <p class="card-text">
                        <%= rs.getString("description") %>
                    </p>

                    <p class="text-muted">
                        Uploaded Date : <%= rs.getString("upload_date") %>
                    </p>

                    <a href="../files/<%=rs.getString("file_name")%>" 
                       class="btn btn-primary btn-sm">
                        View
                    </a>

                    <% 
                    if(type != null && type.equalsIgnoreCase("Assignment")){
                    %>

                    <button class="btn btn-success btn-sm"
                            data-bs-toggle="modal"
                            data-bs-target="#uploadModal<%=rs.getInt("id")%>">
                        Upload Answer
                    </button>

                    <% } %>

                </div>
            </div>
        </div>


        <% 
        if(type != null && type.equalsIgnoreCase("Assignment")){
        %>

        <div class="modal fade" id="uploadModal<%=rs.getInt("id")%>">
            <div class="modal-dialog">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title">Upload Answer PDF</h5>
                        <button class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <form action="${pageContext.request.contextPath}/upload_answer"
                          method="post"
                          enctype="multipart/form-data">

                        <div class="modal-body">

                            <input type="hidden" name="assignment_id"
                                   value="<%=rs.getInt("id")%>">

                            <input type="hidden" name="student_id"
                                   value="<%=s_id%>">

                            <div class="mb-3">
                                <label class="form-label">Select PDF</label>
                                <input type="file"
                                       class="form-control"
                                       name="answer_pdf"
                                       accept="application/pdf"
                                       required>
                            </div>

                        </div>

                        <div class="modal-footer">
                            <button type="submit" class="btn btn-success">
                                Upload
                            </button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

        <% } %>

        <%
        }
        %>

    </div>

</div>
        </div>
    </div>
                     <%
        }
        }catch(Exception e){
            PrintWriter pw=response.getWriter();
            pw.println(e.getMessage());
        }
                          
        %>  
</body>
