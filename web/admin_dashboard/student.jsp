<%-- 
    Document   : notification
    Created on : 15 Jan 2026, 7:29:17 pm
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
    <body style="overflow-x: hidden">
    <div class="row bg-dark p-2 full_page_row min-vh-100 h-100">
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
       <%               Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                          
                        String sql2="select u.user_id, u.name, u.contact, u.email, c.name as course_name from users u join enrollment e on u.user_id=e.student_id join course c on e.course_id=c.id where u.role='student'";
                        PreparedStatement ps = con.prepareStatement(sql2);
                        ResultSet rs = ps.executeQuery();
                    %>
        <div class="col-lg-10 p-3 bg-white border rounded">
            <div class="container mt-5">
                    <div class="card shadow">
                        <div class="card-header text-white">
                            <h4 class="mb-0">Student List</h4>
                        </div>
                        <div class="card-body">
                            
                            <div class="table-responsive">
                                <table class="table table-bordered table-striped table-hover align-middle text-center">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Student ID</th>
                                            <th>Name</th>
                                            <th>Email</th>
                                            <th>Contact</th>
                                            <th>Course Enrolled</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%  
                                            while(rs.next()) {
                                        %>
                                    <tr>
                                        <td><%= rs.getInt("user_id") %></td>
                                        <td><%= rs.getString("name") %></td>
                                        <td><%= rs.getString("email") %></td>
                                        <td><%= rs.getString("contact") %></td>
                                        <td><%= rs.getString("course_name") %></td>
                                    </tr>
                                        <%
                                            }
                                        %>
                                        
                                    </tbody>
                                </table>
                            </div>

                        </div>
                    </div>
                </div>
     
        </div>
        </div>
    
    </body>
</html>
