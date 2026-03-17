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
            <h6 class="text-dark pb-3">Hii <%=tname%> !</h6>
            <div class="row h-auto">
                <div class="col-lg-3 p-2 h-auto">
                    <div class="profile-pic p-2 py-3 text-center border shadow ">
                        <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" alt="alt" class="avatar-image-large border-dark"/>
                        <p class="pt-1 pb-0 text-dark"><%=tname%></p>
                        <p class="text-muted mb-2">Assistant Professor</p>
                    <span class="badge bg-primary">Computer Science Department</span>
                        
                    </div>
                </div>
                <div class="col-lg-9 p-2 h-auto">
                    <div class="card shadow p-4 border">
                        <ul class="nav nav-tabs nav-tabs-top nav-wrapper overflow-auto flex-nowrap d-flex py-3 border border-start-0 border-end-0"   >
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark active " id="pinfo_tab" data-bs-toggle="tab" data-bs-target="#p_info" type="button" role="tab">personal information</button>
                            </li>
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark" id="adress_tab" data-bs-toggle="tab" data-bs-target="#adress" type="button" role="tab">Address</button>
                            </li>
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark" id="role_tab" data-bs-toggle="tab" data-bs-target="#role" type="button" role="tab">role</button>
                            </li>
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark" id="education_tab" data-bs-toggle="tab" data-bs-target="#education" type="button" role="tab">Qualification</button>
                            </li>
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark" id="pinfo_tab" data-bs-toggle="tab" data-bs-target="#security" type="button" role="tab">security</button>
                            </li>
                            <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                <button class="btn btn-outline-dark" id="permission_tab" data-bs-toggle="tab" data-bs-target="#permission" type="button" role="tab">permission</button>
                            </li>
                            
                        </ul>
                        <div class="tab-content">
                            <div class="tab-pane fade-show active" id="p_info">
                                    <div class="d-flex justify-content-between py-3 px-4">
                                        <h6 class="text-dark">Personal information :-</h6>
                                        <button class="btn custom-btn px-2 py-2 rounded" id="pinfo_edit_btn"><i class="bi bi-pencil-square"></i>Edit</button>
                                    </div>
                                    <div class="row g-4 px-4">
                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Email</label>
                                            <p class="mb-0 text-dark">anjali.mehta@college.edu</p>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Contact</label>
                                            <p class="mb-0 text-dark">+91 98765 43210</p>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Date of Birth</label>
                                            <p class="mb-0 text-dark">15 March 1985</p>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Gender</label>
                                            <p class="mb-0 text-dark">Female</p>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Date Joined</label>
                                            <p class="mb-0 text-dark">10 June 2015</p>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="fw-semibold text-muted">Experience</label>
                                            <p class="mb-0 text-dark">10+ Years</p>
                                        </div>

                                    </div>
                            </div>
                            <div class="tab-pane" id="adress">
                                        <div class="d-flex justify-content-between py-3 px-4">
                                        <h6 class="text-dark">Address :-</h6>
                                        <button class="btn custom-btn px-2 py-2 rounded" id="pinfo_edit_btn"><i class="bi bi-pencil-square"></i>Edit</button>
                                    </div>
                                        <div class="row text-center g-4">

                                            <div class="col-md-6">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">Address Line</small>
                                                    <span class="fw-semibold">
                                                        Flat No. 402, Green Residency
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">City</small>
                                                    <span class="fw-bold">Pune</span>
                                                </div>
                                            </div>

                                            <div class="col-md-4">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">District</small>
                                                    <span class="fw-semibold">Pune</span>
                                                </div>
                                            </div>

                                            <div class="col-md-4">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">Taluka</small>
                                                    <span class="fw-semibold">Haveli</span>
                                                </div>
                                            </div>

                                            <div class="col-md-2">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">State</small>
                                                    <span class="fw-semibold">MH</span>
                                                </div>
                                            </div>

                                            <div class="col-md-2">
                                                <div class="p-3 bg-light rounded">
                                                    <small class="text-muted d-block">Pincode</small>
                                                    <span class="fw-semibold">411045</span>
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
                        PrintWriter pw=response.getWriter();
                        pw.println(e.getMessage());
                        }
                                        %>         
     
        </div>
    </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>  
</body>