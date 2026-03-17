<%-- 
    Document   : t_courses
    Created on : 9 Jan 2026, 9:02:21 am
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="td_header.jsp" %>
<%@page import="java.sql.*" %>
<% 
    response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    String name=(String)session.getAttribute("username");
    if(name==null){
    response.sendRedirect("./login_page.jsp");
    return;
}
    %>
<body>
    <% 
        try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                          String sql="select * from users where email=?";
                          PreparedStatement prt=con.prepareStatement(sql);
                          prt.setString(1, name);
                          ResultSet rst=prt.executeQuery();
                          while(rst.next()){
                                String tname=rst.getString("name");
                                int user_id=rst.getInt("user_id");
                                String email=rst.getString("email");
                                String contact=rst.getString("contact");
                                String role=rst.getString("role");
                                String date_joined=rst.getString("date_joined");
                                String password=rst.getString("password");
        %>
    <div class="row bg-dark p-2 pe-3 min-vh-100 h-100">
        <div class="col-lg-2">
            <div class="td-profile text-center">
                    <a><img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" alt="alt" class="img-fluid avatar-image-large"/></a>
                    <p class="text-white pt-1"><%=tname%></p>
                    <a class="custom-btn rounded p-2" href="profile.jsp">view profile</a>
            </div>
            <nav class="pt-3">
                    <ul class="nav flex-column ps-3">
                        <li class="nav-item py-1">
                            <a class="nav-link  text-white" href="t_dashboard.jsp">
                                <i class="bi bi-grid"></i>
                                <span>Dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="t_courses.jsp">
                                <i class="bi bi-mortarboard"></i>
                                <span>My courses</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="student.jsp">
                                <i class="bi bi-people"></i>
                                <span>students</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="result.jsp">
                                <i class="bi bi-bar-chart"></i>
                                <span>result</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="announcement.jsp">
                                <i class="bi bi-megaphone"></i>
                                <span>Announcement</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="../logout.jsp">
                                <i class="bi bi-box-arrow-right"></i>
                                <span>logout</span>
                            </a>
                        </li>
                    </ul>
                </nav>
        </div>
        <div class="col-lg-10 p-3 bg-white border rounded">
            <h3 class="text-center pt-3">Your courses</h3>
            <hr>
                <div class="container my-3">
                    <div class="row g-4">
                    <%
                          
                          String sql2="select * from course where teacher_id=?";
                          PreparedStatement prt2=con.prepareStatement(sql2);
                          prt2.setInt(1, user_id);
                          ResultSet rst2=prt2.executeQuery();
                          int counter=0;
                          %>
                          <div class="row g-4">
                          <%
                          while(rst2.next()){
                            int course_id=rst2.getInt("id");
                            String title=rst2.getString("name");
                            String des=rst2.getString("description");
                            String course_type=rst2.getString("course_type");
                            int prize=rst2.getInt("prize");
                            String img=rst2.getString("image");
                            String date=rst2.getString("created_date");
                           counter++;
                        
                        %>
                  
                    <div class="col-lg-4 col-md-6">
                      <div class="card border shadow-lg h-100 course-card">
                        <div class="position-relative">
                            <img src="../images/<%=img%>"
                               class="card-img-top rounded-top"
                               alt="Course Image" height="150px">
                        </div>
                        <div class="card-body d-flex flex-column">
                          <div class="d-flex justify-content-between align-items-center mb-2">
                            <h5 class="fw-bold mb-0"><%=title%></h5>
                            <span class="text-muted small"><%=date%></span>
                          </div>
                          <p class="text-muted small mb-3">
                            <%=des%>
                          </p>
                          <div class="d-flex justify-content-between mb-3">
                            <div class="text-center">
                              <h6 class="mb-0 fw-bold">24</h6>
                              <small class="text-muted">Lessons</small>
                            </div>
                            <div class="text-center">
                              <h6 class="mb-0 fw-bold">120</h6>
                              <small class="text-muted">Students</small>
                            </div>
                            <div class="text-center">
                              <h6 class="mb-0 fw-bold">4.8 ⭐</h6>
                              <small class="text-muted">Rating</small>
                            </div>
                          </div>

                          <div class="mt-auto d-flex gap-2">
                            <a href="course_detail.jsp?id=<%=course_id%>" class="btn btn-dark btn-sm w-100">Manage</a>
                            <a href="#" class="btn btn-outline-danger btn-sm">
                              <i class="bi bi-trash"></i>
                            </a>
                          </div>
                        </div>
                      </div>
                    </div>
                      <% 
                          }
                          if(counter == 3){
                          %>
                          </div>
                          <%
                            }
                          %>
                  
                  
                </div>
    
        </div>
    </div>
    <% 
                                     }                           
                        } catch (Exception e) {
                        PrintWriter pw=response.getWriter();
                        pw.println(e.getMessage());
                        }
    %>
</body>