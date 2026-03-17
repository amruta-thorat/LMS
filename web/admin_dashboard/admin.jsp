<%-- 
    Document   : admin
    Created on : 11 Jan 2026, 4:44:06 pm
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="admin_header.jsp" %>
<%@page import="java.sql.*" %>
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
<body>
    <div class="row bg-dark p-2  full_page_row min-vh-100 h-100" >
        <div class="col-lg-2 h-auto">
            <div class="td-profile text-center">
                <% 
                    try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                          String sql="select * from users where email=?";
                          PreparedStatement prt=con.prepareStatement(sql);
                          prt.setString(1, name);
                          ResultSet rst=prt.executeQuery();
                          while(rst.next()){
                                String admin_name=rst.getString("name");
                                int user_id=rst.getInt("user_id");
                                String admin_email=rst.getString("email");
                                String admin_contact=rst.getString("contact");
                                String admin_role=rst.getString("role");
                                String admin_date_joined=rst.getString("date_joined");
                                String password=rst.getString("password");
                    %>
                    <% 
                                                try {
                                                Class.forName("com.mysql.cj.jdbc.Driver");
                                                Connection con2=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                                                String sql2="select * from admin_profile where user_id=?";
                                                PreparedStatement prt2=con2.prepareStatement(sql2);
                                                prt2.setInt(1,user_id );
                                                ResultSet rst2=prt2.executeQuery();
                                            
                                                if(rst2.next()){
                                                    String profilePic=rst2.getString("profile");
                                                    
                                                %>
                    <% 
                            if(profilePic == null){
                          %>
                          <img src="../images/default_profile.png" alt="alt" class="avatar-image-large " style="object-fit: cover"/>
                          <%
                            }
                            else{
                            %>
                            <img src="../images/<%=profilePic%>" alt="alt" class="avatar-image-large rounded-circle" style="object-fit: cover"/>
                            <%
                            }
                         %>   
                    <p class="text-white pt-2"><%=admin_name%></p>
                    <a class="custom-btn rounded p-2 ms-5" href="profile.jsp">view profile</a>
                    
                    <% 
                        }
                              
                        } catch (Exception e) {
                        }
                    %>   
                    
           
                    <% 
                        }
                              
                        } catch (Exception e) {
                        }
                    %>
                        
                    
            </div>
            <nav class="pt-3">
                    <ul class="nav flex-column ps-3">
                        <li class="nav-item py-1">
                            <a class="nav-link  text-white " href="admin.jsp">
                                <i class="bi bi-grid"></i>
                                <span>Dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="course.jsp">
                                <i class="bi bi-journal-text"></i>
                                <span>courses</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="student.jsp">
                                <i class="bi bi-people"></i>
                                <span>students</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="teacher.jsp">
                                <i class="bi bi-person-workspace"></i>
                                <span>teacher</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="enrollments.jsp">
                                <i class="bi bi-person-check"></i>
                                <span>Enrollments</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="report.jsp">
                                <i class="bi bi-bar-chart-line"></i>
                                <span>reports</span>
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
        <div class="col-lg-10 p-3 bg-white border rounded h-auto">
            <div class=" row td-header p-1 pb-1">
                <div class="col-4">
                        <a class="navbar-brand pb-3" href="index.html">
                           <i class="navbar-brand-icon bi-book "></i>
                           <span class="text-dark">LMS</span>
                        </a>
                </div>
                <div class="col-8">
                        <div class="row ">
                            <div class="col-10">
                                <div class="search-container  d-flex gap-2 align-items-end justify-content-end">
                                    <input type="text" placeholder="Search here..." class="border border-dark rounded form-control" />
                                    <button class="custom-btn px-2 py-2 btn-dark"> <i class="bi bi-search"></i></button>
                                </div>
                            </div>
                            <div class="col-2">
                                <div class="d-flex gap-3">
                                    <% 
                    try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                            String sql = "SELECT * FROM users WHERE role IS NULL AND isApprove IS NULL";
                            PreparedStatement prt=con.prepareStatement(sql);
                            ResultSet rst=prt.executeQuery();
                            
                            if(!rst.next()){
                    
                    %>
                                    <a class="fs-4 text-dark" href="notification.jsp"><i class="bi bi-bell-fill"></i></a>
                                    <% 
                                     }
                        else{
                                        %>
                                    <a class="fs-4 text-dark" href="notification.jsp">
                                        <i class="fa-solid fa-bell fa-shake"></i>
                                        
                                    </a>
                                    <% 
                                     }                           
                        } catch (Exception e) {
                        PrintWriter pw=response.getWriter();
                        pw.println(e.getMessage());
                        }
                                        %>
                                
                                <a class="fs-4 text-dark"><i class="bi bi-calendar-event"></i></a>
                                </div>
                            </div> 
                        </div>
                </div>
            </div>
            <%
int totalStudents = 0;
int totalTeachers = 0;
int totalCourses = 0;
int totalEnrollments = 0;

try {

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");

PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) AS totals FROM users WHERE role='student'");
ResultSet rs1 = ps1.executeQuery();
if(rs1.next()){
    totalStudents = rs1.getInt("totals");
}

PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) AS totalt FROM users WHERE role='teacher'");
ResultSet rs2 = ps2.executeQuery();
if(rs2.next()){
    totalTeachers = rs2.getInt("totalt");
}

PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) AS totalc FROM course");
ResultSet rs3 = ps3.executeQuery();
if(rs3.next()){
    totalCourses = rs3.getInt("totalc");
}

PreparedStatement ps4 = con.prepareStatement("SELECT COUNT(*) AS totale FROM enrollment");
ResultSet rs4 = ps4.executeQuery();
if(rs4.next()){
    totalEnrollments = rs4.getInt("totale");
}

} catch(Exception e){
out.println(e);
}
%>
            <div class="row px-3 py-2 h-auto">
                <div class="col-lg-8">
                <div class="container mt-3">
                   <div class="row g-3">
                       <div class="col-lg-6 col-md-6 col-12">
                           <div class="card shadow border-0 h-100">
                               <div class="card-body d-flex justify-content-between align-items-center">
                                   <div>
                                       <h6 class="text-muted">Total Students</h6>
                                       <h3 class="fw-bold"><%=totalStudents%></h3>
                                   </div>
                                   <i class="bi bi-people fs-1 text-primary"></i>
                               </div>
                           </div>
                       </div>

                       <div class="col-lg-6 col-md-6 col-12">
                           <div class="card shadow border-0 h-100">
                               <div class="card-body d-flex justify-content-between align-items-center">
                                   <div>
                                       <h6 class="text-muted">Teacher Staff</h6>
                                       <h3 class="fw-bold"><%=totalCourses%></h3>
                                   </div>
                                   <i class="bi bi-person-workspace fs-1 text-success"></i>
                               </div>
                           </div>
                       </div>
                   </div>
                    <div class="row py-4">
                       <div class="col-lg-6 col-md-6 col-12">
                           <div class="card shadow border-0 h-100">
                               <div class="card-body d-flex justify-content-between align-items-center">
                                   <div>
                                       <h6 class="text-muted">Total Courses</h6>
                                       <h3 class="fw-bold"><%= totalCourses%></h3>
                                   </div>
                                   <i class="bi bi-book fs-1 text-warning"></i>
                               </div>
                           </div>
                       </div>

                       <div class="col-lg-6 col-md-6 col-12">
                           <div class="card shadow border-0 h-100">
                               <div class="card-body d-flex justify-content-between align-items-center">
                                   <div>
                                       <h6 class="text-muted">Students Enrolled</h6>
                                       <h3 class="fw-bold"><%= totalEnrollments%></h3>
                                   </div>
                                   <i class="bi bi-mortarboard fs-1 text-danger"></i>
                               </div>
                           </div>
                       </div>

                   </div>
               </div>
                </div>
                <%
                   
                    
                
                %>
                <div class="col-lg-4 py-3">
                     <div class="card shadow border p-2">
                        <div class="card-header  fw-semibold d-flex align-items-center" style="color: var(--primary-color)">
                              <i class="bi bi-trophy-fill me-2"></i>
                              Top Performing Course
                        </div>
                        <div class="card shadow-sm border my-1">
                                <div class="p-3">
                                    <div class="d-flex justify-content-between">
                                       <h6 class="fw-semibold mb-1 text-dark" >Advanced Java</h6>
                                       <button class="btn btn-outline-dark ">view</button>
                                    </div>
                                  
                                  <small class="text-muted d-block mb-1">
                                    <i class="bi bi-person"></i> Amruta Thorat
                                  </small>
                                  <div class="d-flex justify-content-between align-items-center">
                                    <div class="text-warning small">
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-half"></i>
                                      <span class="text-muted ms-1">4.5</span>
                                    </div>

                                    <!-- Students -->
                                    <span class="badge bg-dark text-white">
                                      <i class="bi bi-people"></i> 1240
                                    </span>

                                  </div>

                                </div>
                        </div>
                        <div class="card shadow-sm border my-1">
                                <div class="p-3">
                                    <div class="d-flex justify-content-between">
                                       <h6 class="fw-semibold mb-1 text-dark" >PHP</h6>
                                       <button class="btn btn-outline-dark ">view</button>
                                    </div>
                                  
                                  <small class="text-muted d-block mb-1">
                                    <i class="bi bi-person"></i> smita rane
                                  </small>
                                  <div class="d-flex justify-content-between align-items-center">
                                    <div class="text-warning small">
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-half"></i>
                                      <span class="text-muted ms-1">4.5</span>
                                    </div>

                                    <!-- Students -->
                                    <span class="badge bg-dark text-white">
                                      <i class="bi bi-people"></i> 1080
                                    </span>

                                  </div>

                                </div>
                        </div>
                        <div class="card shadow-sm border my-1">
                                <div class="p-3">
                                    <div class="d-flex justify-content-between">
                                       <h6 class="fw-semibold mb-1 text-dark" >basics of math</h6>
                                       <button class="btn btn-outline-dark ">view</button>
                                    </div>
                                  
                                  <small class="text-muted d-block mb-1">
                                    <i class="bi bi-person"></i> sita mahalaxmi
                                  </small>
                                  <div class="d-flex justify-content-between align-items-center">
                                    <div class="text-warning small">
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-fill"></i>
                                      <i class="bi bi-star-half"></i>
                                      <span class="text-muted ms-1">4.5</span>
                                    </div>

                                    <!-- Students -->
                                    <span class="badge bg-dark text-white">
                                      <i class="bi bi-people"></i> 820
                                    </span>

                                  </div>

                                </div>
                        </div>
                        
                   </div>
                </div>  
            </div>
        </div>
    </div>

</body>