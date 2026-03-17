<%-- 
    Document   : notification
    Created on : 15 Jan 2026, 7:29:17 pm
    Author     : Amruta05
--%>
<%@page import="com.mysql.cj.jdbc.PreparedStatementWrapper"%>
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
    <div class="row bg-dark p-2 full_page_row  min-vh-100 h-100"  >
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
                            <a class="nav-link text-white " href="announcement.jsp">
                                <i class="bi bi-person-check"></i>
                                <span>Enrollments</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white ">
                                <i class="bi bi-cash-coin"></i>
                                <span>Earnings</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white">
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
        <div class="col-lg-10 p-3 bg-white border rounded h-auto ps-5">
            <div class="container mt-4">
                <h4 class="mb-4">Teachers Management</h4>
                <div class="row">
                    <div class="col-lg-7 ">
                        <div class="accordion">
                           
                            <% 
                                try {
                                       Class.forName("com.mysql.cj.jdbc.Driver");
                                       Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                                       String sql="select * from users where role='teacher'"; 
                                       PreparedStatement prt=con.prepareStatement(sql);
                                       ResultSet rst=prt.executeQuery();
                                       while(rst.next()){
                                            int uid=rst.getInt(1);
                                            String uname=rst.getString(2);
                                            String uemail=rst.getString(4);
                                            String ucontact=rst.getString(3);
                                            String udate=rst.getString(8);
                                %>
                               
                            <div class="accordion-item ">
                                <b class="accordion-header">
                                    <button class="accordion-button py-1 px-4" data-bs-toggle="collapse" data-bs-target="#section<%=uid%>" style="background: white;
    color: black;
    font-weight: 600;
    border: 2px solid black;
    padding: 14px 18px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);">
                                        <div class="d-flex gap-2 justify-content-center align-items-center">
                                            <img src="../images/young-woman-glasses-works-laptop-while-sitting-table.jpg" alt="alt" class="avatar-image"/>
                                            <b><%=uname%></b>
                                        </div> 
                                    </button>  
                                </b>
                                <div class="accordion-collapse collapse " id="section<%=uid%>" >
                                    <div class="accordion-body border border-2 border-top-0 border-dark shadow shadow-4">
                                        <div class="accordion-body">
                                            <p class="mb-1 text-dark w-auto "><strong>Email:</strong><span class="text-break"><%=uemail%></span></p>
                                            <div class="row mb-3">
                                               
                                              <div class="col-lg-6 d-flex flex-column">
                                                <p class="mb-1 text-dark"><strong>user id:</strong> <%=uid%></p>
                                                
                                                <p class="mb-1 text-dark"><strong>Mobile:</strong> <%=ucontact%></p>
                 
                                              </div>

                                              <div class="col-lg-6 d-flex flex-column">
                                                <p class="mb-1 text-dark"><strong>Date of joined:</strong><%=udate%></p>
                                                <p class="mb-1 text-dark">
                                                  <strong>Status:</strong>
                                                  <span class="badge bg-success">Active</span>
                                                </p>
                                              </div>
                                            </div>

                                            <div class="d-flex justify-content-end gap-2">
                                              <a class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#info<%=uid%>">
                                                <i class="bi bi-eye"></i> View
                                              </a>

                                              <a href="teacher_edit.jsp?id=1" class="btn btn-outline-secondary btn-sm">
                                                <i class="bi bi-pencil"></i> Edit
                                              </a>

                                              <button class="btn btn-outline-danger btn-sm"
                                                      onclick="confirmDeactivate(1)">
                                                <i class="bi bi-person-x"></i> Deactivate
                                              </button>
                                            </div>

                                          </div>
                                                <div class="modal fade " id="info<%=uid%>" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-hidden="true" aria-labelledby="user_info">
                                                    <div class="modal-dialog modal-lg border">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <div class="d-flex align-items-center mb-1">
                                                                    <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="rounded-circle border me-3" width="80" height="80">
                                                                    <div>
                                                                        <h6 class="mb-1 text-dark">Prof. Amruta Thorat</h5>
                                                                        <span class="badge bg-success">Active</span>
                                                                        <p class="text-muted mb-0">Computer Science Department</p>
                                                                    </div>
                                                                </div>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal">    </button>
                                                            </div>
                                                                    <div class="modal-body">
                                                                        <div class="modal-body">
                                                                            <h6 class=" mb-3 text-dark">Basic Information</h6>
                                                                            <div class="row mb-3">
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Email:</strong> <span class="text-break">amrutathorat.longemail@collegeuniversity.edu</span></p>
                                                                                    <p><strong>Mobile:</strong> 9876543210</p>
                                                                                    <p><strong>Gender:</strong> Female</p>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Employee ID:</strong> TCH1023</p>
                                                                                    <p><strong>Date of Joining:</strong> 12 Jan 2021</p>
                                                                                    <p><strong>Experience:</strong> 5 Years</p>
                                                                                </div>
                                                                            </div>

                                                                            <hr>
                                                                            <h6 class="mb-3 text-dark">Qualification Details</h6>
                                                                            <div class="row mb-3">
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Highest Qualification:</strong> M.Tech</p>
                                                                                    <p><strong>Degree:</strong> Bachelor of Engineering</p>
                                                                                    <p><strong>Stream:</strong> Computer Engineering</p>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <p><strong>University:</strong> Pune University</p>
                                                                                    <p><strong>Year of Passing:</strong> 2019</p>
                                                                                </div>
                                                                            </div>

                                                                            <hr>
                                                                            <h6 class="mb-3 text-dark">Teaching Information</h6>
                                                                            <div class="row mb-3">
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Subjects:</strong> Java, DBMS, Data Structures</p>
                                                                                    <p><strong>Classes Assigned:</strong> FY, SY, TY</p>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Employment Type:</strong> Full-Time</p>
                                                                                    <p><strong>Courses Assigned:</strong> 6</p>
                                                                                </div>
                                                                            </div>

                                                                            <hr>
                                                                            <h6 class="mb-3 text-dark">Address</h6>
                                                                            <div class="row mb-3">
                                                                                <div class="col-md-12">
                                                                                    <p>
                                                                                        <strong>Address:</strong>
                                                                                        Flat 203, Shree Apartment, Karve Nagar, Pune, Maharashtra – 411052
                                                                                    </p>
                                                                                </div>
                                                                            </div>

                                                                            <hr>
                                                                            <h6 class="fw-bolder mb-3">System Information</h6>
                                                                            <div class="row">
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Username:</strong> amruta.thorat</p>
                                                                                    <p><strong>Last Login:</strong> 20 Jan 2026, 10:15 AM</p>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <p><strong>Account Created:</strong> 05 Jan 2021</p>
                                                                                    <p><strong>Verification Status:</strong>
                                                                                        <span class="badge bg-success">Verified</span>
                                                                                    </p>
                                                                                </div>
                                                                            </div>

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
                                    } catch (Exception e) {
                                    }
                             %>
                           
                        </div>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
    </body>
    
</html>
