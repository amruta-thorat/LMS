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
                    <ul class="navbar nav">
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
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">practice</span>
                            </a>
                        </li>
                        <br>
                        <li class="nav-item">
                            <a class="nav-link text-white " href="#">
                                <i class="bi bi-clipboard-data"></i>
                                <span class="ps-2">results</span>
                            </a>
                        </li>
                        <hr>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-graph-up-arrow"></i>
                                <span class="ps-2">Your progress</span>
                            </a>
                        </li>
                        <hr>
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
                <div class="p-5">
                    <h6>Introduction of operating system</h6>
                    <p>An Operating System(OS) is a software that manages and handles hardware and software resources of a computing device.</p>
                    <ul>
                        <li>Manages computer resources such as CPU, memory, and files</li>
                        <li>Acts as an interface between user and hardware</li>
                        <li>Performs core functions like process, memory, and file management</li>
                    </ul>
                    <b>Lesson 1 Quiz – Operating System Basics</b>
                    <form>
                        <div class="mb-4">
                            <p><strong>Q1. What is an Operating System?</strong></p>

                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="q1">
                                <label class="form-check-label">Interface between user and hardware</label>
                            </div>

                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="q1">
                                <label class="form-check-label">Programming language</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="q1">
                                <label class="form-check-label">compiler</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="q1">
                                <label class="form-check-label">cyber security</label>
                            </div>
                        </div>
                    
                    
                    
                </form>
                    <div class="d-flex gap-3 justify-content-end">
                        <button class="btn btn-success">previous</button>
                        <button class="btn btn-success">next</button>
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
