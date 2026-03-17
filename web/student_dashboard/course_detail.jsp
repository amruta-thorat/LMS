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
                          String contact=rst.getString("contact");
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
            <div class="col-lg-10 bg-white rounded shadow dashboard-content" style="border-radius: var(--border-radius-large); ">
                <div class="row p-3">
                    <div class="col-6">
                        <h6 class="text-primary pt-2">Welcome back! Amruta</h6>
                    </div>
                    <div class="col-5">
                        <div class="search-box" style="position:relative;">
                            <input type="text" class="search-bar w-lg-50 w-100" id="course-search" placeholder="search here..." style="position:absolute; padding:8px 50px; border-radius: 10px">
                            <i class="bi bi-search" style="position:absolute; z-index: 2; top:10px; left: 26px"></i>
                        </div>
                    </div>
                    <div class="col-1 fs-4">
                        <i class="bi bi-bell-fill"></i>
                    </div>
                </div>
                <hr>
                <div class="row p-5">
                     <div class="col-md-6 p-0">
                         <% 
                               int c_id=Integer.parseInt(request.getParameter("id"));
                               String sql1="select * from course where id=?";
                               PreparedStatement prt1=con.prepareStatement(sql1);
                               prt1.setInt(1, c_id);
                               ResultSet rst1=prt1.executeQuery();
                               while(rst1.next()){
                               int course_id=rst1.getInt(1);
                               int teacher_id=rst1.getInt(2);
                               
                                String title=rst1.getString("name");
                                String des=rst1.getString("description");
                                String course_type=rst1.getString("course_type");
                                int prize=rst1.getInt("prize");
                                String img=rst1.getString("image");
                                String date=rst1.getString("created_date");
                               
                             %>
                            <div class="course-banner">
                                <div>
                                    <h2 class="fw-bold"><%=title%></h2>
                                    <p class="mb-2">Beginner to Advanced</p>

                                    <div class="rating">
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-half"></i>
                                        <span class="ms-2">4.5 (1,240 students)</span>
                                    </div>
                                </div>
                            </div>

                            <div class="p-4">
                                <h5 class="fw-semibold mb-3">Course Overview</h5>
                                <p>
                                    <%=des%>
                                </p>

                                <div class="row mt-4">
                                    <div class="col-6 mb-3">
                                        <i class="bi bi-clock text-primary"></i>
                                        <span class="ms-2">8 Weeks</span>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <i class="bi bi-collection-play text-primary"></i>
                                        <span class="ms-2">42 Lessons</span>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <i class="bi bi-bar-chart text-primary"></i>
                                        <span class="ms-2">Beginner Level</span>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <i class="bi bi-award text-primary"></i>
                                        <span class="ms-2">Certificate</span>
                                    </div>
                                </div>

                                <h6 class="fw-semibold mt-4 text-dark">What you’ll learn</h6>
                                <ul class="list-unstyled">
                                    <li><i class="bi bi-check-circle text-success"></i> Core Java & OOP</li>
                                    <li><i class="bi bi-check-circle text-success"></i> Spring Boot & REST APIs</li>
                                    <li><i class="bi bi-check-circle text-success"></i> Database & SQL</li>
                                    <li><i class="bi bi-check-circle text-success"></i> Real-world Projects</li>
                                </ul>
                            </div>
                        </div>

                        
                        <div class="col-md-6 bg-light p-4">
                            <h4 class="fw-bold mb-3">Enroll Now</h4>
                            <p class="text-muted mb-4">
                                Fill in your details to enroll in this course.
                            </p>

                            <form method="post" action="${pageContext.request.contextPath}/course_enrollment">
                                <div class="mb-3">
                                    <input type="hidden" value="<%=course_id %>" name="c_id">
                                    <input type="hidden" name="s_id" value="<%=s_id%>">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" class="form-control" value="<%=sname%>" placeholder="Enter your name" required>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" class="form-control" value="<%=name%>" placeholder="Enter your email" required>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">Mobile Number</label>
                                    <input type="tel" class="form-control" value="<%=contact%>" placeholder="Enter mobile number" required>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">Experience Level</label>
                                    <select class="form-select" name="level">
                                        <option value="student">Student</option>
                                        <option value="beginner">Beginner</option>
                                        <option value="intermediate">Intermediate</option>
                                        <option value="professional">Working Professional</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">course name</label>
                                    <input type="text" class="form-control" value="<%=title%>" required>
                                </div>
                                <button class="btn btn-primary w-100 py-2">
                                    Enroll Now <i class="bi bi-arrow-right"></i>
                                </button>
                            </form>

                            <p class="text-center text-muted mt-3 small">
                                🔒 Your information is safe with us
                            </p>
                        </div>
                        </div>
                            <% }
                            %>
            </div>
        </div>
    </div>
                     <%
        }
        }catch(Exception e){
        }
                          
        %>  
</body>
