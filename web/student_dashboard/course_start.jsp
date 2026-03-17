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
                            <a class="nav-link text-white py-2" href="#">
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
            <div class="col-lg-10 bg-white rounded shadow dashboard-content p-4" style="border-radius: var(--border-radius-large); ">
                <nav class="nav px-lg-5">
                    <div class="dropdown">
                        <a href="course_start.jsp" class="btn pe-0">
                            Lessons
                          </a>
                          <button type="button"
                                  class="btn ps-0 dropdown-toggle dropdown-toggle-split"
                                  data-bs-toggle="dropdown">
                          </button>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item ">lesson 1</a></li>
                            <li><a class="dropdown-item">lesson 2</a></li>
                            <li><a class="dropdown-item">lesson 3</a></li>
                            <li><a class="dropdown-item text-muted">lesson 4</a></li>
                            <li><a class="dropdown-item text-muted">lesson 5</a></li>
                        </ul>
                    </div>
                    <div class="dropdown">
                        <a class="btn pe-0" href="course_tutorial.jsp">Tutorials</a>
                        <button class="btn ps-0 dropdown-toggle dropdown-toggle-split" type="button" data-bs-toggle="dropdown"></button>
                        <ul class="dropdown-menu">
                            <li class="nav-item"><a class="dropdown-item text-dark">Introduction</a></li>
                            <li class="nav-item"><a class="dropdown-item text-dark">types of os</a></li>
                            <li class="nav-item"><a class="dropdown-item text-dark">Application</a></li>
                        </ul>
                    </div>
                    <li class="nav-item"><a class="nav-link text-dark" href="course_content.jsp">content</a></li>
                    
                    <li class="nav-item"><a class="nav-link text-dark" href="course_assignment.jsp">Assignments</a></li>
                </nav>
                <div class="p-5 text-center mx-lg-5 border my-3 text-white shadow" style="background:linear-gradient( rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('../images/elerning_1.jpg');">
                    <h6 class="text-white">welcome to operating system</h6>
                    <p class="text-white">instructor : rama patil</p>
                    <p class="text-white">modules 5 | lessons 25</p>
                    <button class="btn btn-primary">start learning</button>
                </div>
                <div class="row px-5">
                    <div class="col-lg-4 p-3 mb-2">
                        <div class="border shadow p-3 h-100">
                            <b class="ps-2 pb-4">Curriculum</b>
                            <ul class="nav flex-column">
                                <li class="nav-item"><a class="nav-link text-success">Lesson 1 <i class="bi bi-check-circle-fill"></i></a></li>
                                <li class="nav-item"><a class="nav-link text-dark">Lesson 2</a></li>
                                <li class="nav-item"><a class="nav-link text-dark">Lesson 3 <i class="bi bi-shield-lock"></i> </a></li>
                                <li class="nav-item"><a class="nav-link text-dark">Lesson 4 <i class="bi bi-shield-lock"></i> </a></li>
                                <li class="nav-item"><a class="nav-link text-dark">Lesson 5 <i class="bi bi-shield-lock"></i> </a></li>
                                <li class="nav-item"><a class="nav-link text-dark">Lesson 6 <i class="bi bi-shield-lock"></i> </a></li>
                            </ul>
                        </div>
                        
                    </div>
                    <div class="col-lg-8 p-lg-3">
                        <div class="border shadow p-3 h-100">
                            <h6 class="text-dark">Lesson 1 : Introduction</h6>
                            <p>This lesson explains the basics of the course.</p>
                            <div class="vedio-box">
                                <iframe width="100%" height="315" src="https://www.youtube.com/embed/A0pu92-pYhE?si=3KscZJVmz9zpDwTP" frameborder="0" allowfullscreen></iframe>
                            </div>
                            <div class="py-2 d-flex gap-3">
                                <button class="btn btn-primary">marked as complete</button>
                                <button class="btn btn-primary">next lesson</button>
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
        }
                          
        %>  
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
