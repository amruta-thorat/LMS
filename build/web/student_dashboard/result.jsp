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
                        <div class="container mt-5">

    <h3 class="fw-bold mb-4">My Results</h3>

    <!-- Nav Tabs -->
    <ul class="nav nav-tabs" id="studentResultTabs" role="tablist">

        <li class="nav-item" role="presentation">
            <button class="nav-link active"
                    id="assignment-tab"
                    data-bs-toggle="tab"
                    data-bs-target="#assignment"
                    type="button"
                    role="tab">
                Assignment Results
            </button>
        </li>

        <li class="nav-item" role="presentation">
            <button class="nav-link"
                    id="test-tab"
                    data-bs-toggle="tab"
                    data-bs-target="#test"
                    type="button"
                    role="tab">
                Test Results
            </button>
        </li>

    </ul>

    <!-- Tab Content -->
    <div class="tab-content mt-4" id="studentResultTabsContent">

        <!-- Assignment Results -->
        <div class="tab-pane fade show active" id="assignment" role="tabpanel">
            <div class="card shadow">
                <div class="card-body table-responsive">
                    <table class="table table-bordered table-striped table-hover text-center align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>Assignment Title</th>
                                <th>Marks</th>
                                <th>Status</th>
                                <th>Submitted On</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Java OOP Assignment</td>
                                <td>85 / 100</td>
                                <td><span class="badge bg-success">Evaluated</span></td>
                                <td>2026-03-10</td>
                            </tr>
                            <tr>
                                <td>Database Design Assignment</td>
                                <td>-</td>
                                <td><span class="badge bg-warning text-dark">Pending</span></td>
                                <td>2026-03-11</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Test Results -->
        <div class="tab-pane fade" id="test" role="tabpanel">
            <div class="card shadow">
                <div class="card-body table-responsive">
                    <table class="table table-bordered table-striped table-hover text-center align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>Test Name</th>
                                <th>Marks</th>
                                <th>Status</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Mid-Term Test</td>
                                <td>40 / 50</td>
                                <td><span class="badge bg-success">Evaluated</span></td>
                                <td>2026-03-15</td>
                            </tr>
                            <tr>
                                <td>Quiz 1</td>
                                <td>18 / 20</td>
                                <td><span class="badge bg-success">Completed</span></td>
                                <td>2026-03-12</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>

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
