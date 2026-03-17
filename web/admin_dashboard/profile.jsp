<%-- 
    Document   : profile
    Created on : 12 Jan 2026, 6:25:01 pm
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
        <div class="col-lg-2">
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
                                                    String gender=rst2.getString("gender");
                                                    String dob=rst2.getString("dob");
                                                    String address=rst2.getString("address_line");
                                                    String city=rst2.getString("city");
                                                    String district=rst2.getString("district");
                                                    String division=rst2.getString("division");
                                                    String state=rst2.getString("state");
                                                    String pincode=rst2.getString("pincode");
                                                    String department=rst2.getString("department");
                                                    String designation=rst2.getString("designation");
                                                    String experience=rst2.getString("experiences");
                                                    String specialization=rst2.getString("specialization");
                                                    String hq=rst2.getString("highest_qualification");
                                                    String degree=rst2.getString("degree");
                                                    String stream=rst2.getString("stream");
                                                    String university=rst2.getString("university");
                                                    String yop=rst2.getString("year_of_passing");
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
        <div class="col-lg-10 p-3 ps-4 bg-white border rounded"> 
            <h6 class="text-dark pb-3">Hii <%=admin_name%> !</h6>
            
            <div class="row h-auto">
                <div class="col-lg-3 p-2 h-auto">
                    <div class="profile-pic p-2 py-3 text-center border shadow ">
                        <div class="text-end mb-0 pb-0">
                            <button class="custom-btn p-1" data-bs-toggle="modal" data-bs-target="#profile-img"><i class="bi bi-pencil-square"></i></button>
                        </div>
                        <% 
                            if(profilePic == null){
                          %>
                          <img src="../images/default_profile.png" alt="alt" class="avatar-image-extra-large border-dark rounded-circle" style="height: 120px; width:120px ; object-fit: cover"/>
                          <%
                            }
                            else{
                            %>
                            <img src="../images/<%=profilePic%>" alt="alt" class="avatar-image-extra-large border-dark rounded-circle" style="height: 120px; width:120px ; object-fit: cover"/>
                            <%
                            }
                         %>   
                        
                        <p class="pt-1 pb-0 text-dark"><%=admin_name%></p>
                        <p class="pt-0"><%=admin_role%></p>
                        
                    </div>
                </div>
                        <div class="modal" id="profile-img">
                            <div class="modal-dialog ">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <b>Edit profile photo</b>
                                        <button class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body text-center">
                                        <div class="mb-3">
                                            <% 
                            if(profilePic == null){
                          %>
                          <img src="../images/default_profile.png" 
                                                id="currentPic"
                                                class="rounded-circle avatar-image-extra-large border-dark shadow"
                                                width="120"
                                                height="120"
                                                alt="Profile Picture">
                          <%
                            }
                            else{
                            %>
                            <img src="..\images\<%=profilePic%>" 
                                                id="currentPic"
                                                class="rounded-circle shadow avatar-image-extra-large border-dark"
                                                width="120"
                                                height="120"
                                                alt="Profile Picture">
                            <%
                            }
                         %>   
                                            
                                           <p class="text-muted mt-2 mb-0">Current photo</p>
                                        </div>
                         <%
                             if(profilePic != null){
                             %>
                             <form method="post" action="${pageContext.request.contextPath}/removeprofile">
                             <input type="hidden" value="<%=user_id%>" name="user_id">
                             <button type="submit"
                                                class="btn btn-sm btn-outline-danger">
                                            Remove photo
                                        </button>
                             </form>
                             <%
                             
                             }
                             %>
                                        
                          <form method="post" action="${pageContext.request.contextPath}/profile_pic" enctype="multipart/form-data">
                                        <div class="mb-3 mt-3">
                                            <label for="profilePic" class="form-label fw-semibold">
                                                Upload new photo
                                            </label>
                                            <input type="file"
                                                   class="form-control"
                                                   id="profilePic"
                                                   name="profilePic"
                                                   accept="image/*"
                                                   onchange="previewImage(event)"
                                                   enctype="multipart/form-data"
                                                   
                                                   required>
                                            <input type="hidden" value="<%= user_id %>" name="user_id">
                                            <small class="text-muted">
                                                JPG, PNG only • Max size 2MB
                                            </small>
                                        </div>
                                        <div class="mb-3 d-none" id="previewBox">
                                            <p class="fw-semibold mb-2">Preview</p>
                                            <img id="previewImg"
                                                 class="rounded-circle border shadow"
                                                 width="120"
                                                 height="120"
                                                 alt="Preview Image">
                                        </div>

                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                                            Cancel
                                        </button>
                                        <button type="submit" class="btn btn-primary" id="saveBtn">
                                            Save Changes
                                        </button>
                                    </div>
                </form>
                                </div>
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
                            <div class="tab-pane fade-show active" id="p_info" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <div class="p-2 d-flex justify-content-between">
                                        <b><i class="bi bi-person-fill"></i> personal information:</b>
                                        
                                                <button class="custom-btn px-2 py-2 rounded" id="p_info_edit_btn"><i class="bi bi-pencil-square"></i> Edit</button>
                                                   
                                        
                                    </div>
                                    <div id="pinfo">
                                        <ul class="text-dark d-flex flex-column gap-2">
                                            <li class="text-dark">Full name: <%=admin_name%></li>
                                            <li class="text-dark">email: <%=admin_email%></li>
                                            <li class="text-dark">contact: <%=admin_contact%></li>
                                          
                                            
                                            <li class="text-dark">Gender:
                                                <% if(gender == null){
                                                    
                                                %>
                                                <span class="text-muted"> no </span>
                                                <% 
                                                    }else{
                                                %>
                                                    <span class=""> <%= gender %> </span>
                                                <%
                                                        }
                                                %>     
                                            </li>
                                            <li class="text-dark">date of birth:
                                                <% if(dob == null){   
                                                %>
                                                <span class="text-muted"> no </span>
                                                <% 
                                                    }else{
                                                %>
                                                    <span class=""> <%=dob%> </span>
                                                <%
                                                        }
                                                %>  
                              
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="d-none" id="pinfo_edit">
                                        <% 
                                            if(gender == null && dob == null){
                                            %>
                                            <form action="${pageContext.request.contextPath}/admin_profile_info_update" method="post" id="profile_forms">
                                            <ul class="text-dark d-flex flex-column gap-2">
                                                <li class="text-dark">Full name: <%=admin_name%></li>
                                                <li class="text-dark ">email: <%=admin_email%></li>
                                                <li class="text-dark">contact: <%=admin_contact%></li>
                                                <input type="hidden" value="<%=user_id%>" name="user_id">
                                                <li class="text-dark">Gender:  
                                                    <input type="radio" value="female" name="gender" class="ms-3 form-check-input" required> Female
                                                    <input type="radio" value="male" name="gender" class="ms-3 form-check-input" required> male
                                                </li>
                                                <li class="text-dark">date of birth: <input type="date" class="form-control d-inline w-50" name="dob" required></li>
                                            </ul>
                                            <div class="text-end d-flex gap-3 justify-content-end">
                                                <button class="custom-btn rounded" type="button" id="cancel-btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                       </form>
                                            
                                            
                                            <%
                                        }else{
                                            %>
                                            <form action="${pageContext.request.contextPath}/admin_profile_info_update" method="post" id="profile_forms">
                                            <ul class="text-dark d-flex flex-column gap-2">
                                                <li class="text-dark">Full name: <%=admin_name%></li>
                                                <li class="text-dark ">email: <%=admin_email%></li>
                                                <li class="text-dark">contact: <%=admin_contact%></li>
                                                <input type="hidden" value="<%=user_id%>" name="user_id">
                                                <li class="text-dark">Gender:  
                                                    <input type="radio" value="female" name="gender" class="ms-3 form-check-input" required> Female
                                                    <input type="radio" value="male" name="gender" class="ms-3 form-check-input" required> male
                                                </li>
                                                <li class="text-dark">date of birth: <input type="date" class="form-control d-inline w-50" name="dob" required></li>
                                            </ul>
                                            <div class="text-end d-flex gap-3 justify-content-end">
                                                <button class="custom-btn rounded" type="button" id="cancel-btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                       </form>
                                            
                                            
                                            <%
                                            }
                                            %>
                                        
                                    </div>
                                    
                                    
                                </div>
                            </div>
                            <div class="tab-pane" id="adress" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <% if(address == null){
                                        %>
                                        
                                    <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-geo-alt-fill"></i> Address:</b>
                                        <button class="custom-btn px-2 py-2 rounded" id="address_add_btn"><i class="bi bi-plus-lg"></i> Add</button>
                                    </div>
                                    <div class="" id="address">
                                        <p class="px-3">no address added</p>
                                    </div>
                                        <%
                                        }else{
                                        %>
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <b class="mb-0">
                                                <i class="bi bi-geo-alt-fill "></i> Address
                                            </b>
                                            <button class="custom-btn rounded px-2 py-2" id="address_add_btn">
                                                <i class="bi bi-pencil-square"></i> Edit
                                            </button>
                                        </div>
                                        <div class="row g-3 text-dark" id="address">
                                            <div class="col-md-12">
                                                <small class="text-muted">Address Line</small>
                                                <div class="fw-semibold"><%= address %></div>
                                            </div>
                                            <div class="col-md-4 col-6">
                                                <small class="text-muted">City</small>
                                                <div class="fw-semibold"><%= city %></div>
                                            </div>
                                            <div class="col-md-4 col-6">
                                                <small class="text-muted">District</small>
                                                <div class="fw-semibold"><%= district %></div>
                                            </div>
                                            <div class="col-md-4 col-6">
                                                <small class="text-muted">Division</small>
                                                <div class="fw-semibold"><%= division %></div>
                                            </div>
                                            <div class="col-md-4 col-6">
                                                <small class="text-muted">State</small>
                                                <div class="fw-semibold"><%= state %></div>
                                            </div>
                                            <div class="col-md-4">
                                                <small class="text-muted">Pincode</small>
                                                <div class="fw-semibold"><%= pincode %></div>
                                            </div>
                                        </div>
                                        <%
                                         }
                                        %>
                                    <div id="address_form" class="p-3 d-none">
                                        <b class="py-3 text-center">Add your address</b>
                                        <hr>
                                        <form class="" id="address_forms" action="${pageContext.request.contextPath}/admin_profile_address" method="post">
                                            <input type="hidden" value="<%=user_id%>" name="user_id">
                                            <div class="row py-2">
                                                <div class="col-lg-6">
                                                    <label class="form-label">Address Line</label>
                                                    <% 
                                                        if(address == null){
                                                    %>
                                                    <input type="text" name="address_line" class="form-control text-start" placeholder="House No, Street Name" required>
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="text" name="address_line" class="form-control text-start" placeholder="House No, Street Name" value="<%=address%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                                <div class="col-lg-6">
                                                    <label class="form-label">City</label>
                                                    <% 
                                                        if(city == null){
                                                    %>
                                                    <input type="text" name="city" class="form-control" required>
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="text" name="city" class="form-control" value="<%=city%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                            </div>
                                            <div class="row py-2">
                                                <div class="col-lg-6">
                                                    <label class="form-label">Division</label>
                                                    <% 
                                                        if(division == null){
                                                    %>
                                                    <input type="text" name="division" class="form-control" >
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="text" name="division" class="form-control" value="<%=division%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                                <div class="col-lg-6">
                                                    <label class="form-label">District</label>
                                                    <% 
                                                        if(district == null){
                                                    %>
                                                    <input type="text" name="district" class="form-control" required>
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="text" name="district" class="form-control" value="<%=district%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                            </div>
                                            <div class="row py-2">
                                                <div class="col-lg-6">
                                                    <label class="form-label">State</label>
                                                    <% 
                                                        if(state == null){
                                                    %>
                                                    <input type="text" name="state" class="form-control" required>
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="text" name="state" class="form-control" value="<%=state%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                                <div class="col-lg-6">
                                                    <label class="form-label">pin code</label>
                                                    <% 
                                                        if(pincode == null){
                                                    %>
                                                    <input type="number" name="pincode" class="form-control" required>
                                                    
                                                    <% 
                                                        }else{
                                                        %>
                                                        <input type="number" name="pincode" class="form-control" value="<%=pincode%>" required>
                                                     <% 
                                                         
                                                        }%>
                                                </div>
                                            </div>
                                            <div class="pt-3 text-end">
                                                <button class="custom-btn rounded" type="button" id="address_cancel-btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                        </form>
                                    </div>
                                    
                                </div>
                            </div>
                            <div class="tab-pane" id="role" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-person-badge"></i> role:</b>
                                        <button class="custom-btn px-2 py-2 rounded" id="role_edit_btn"><i class="bi bi-pencil-square"></i> Edit</button>
                                    </div>
                                    <div  id="role_info">
                                        <ul class="text-dark d-flex flex-column gap-2">
                                            <li class="text-dark">Role: <%=admin_role%></li>
                                            <li class="text-dark">Department:
                                                <%
                                                    if(department == null){
                                                    %>
                                                <span class="text-muted">no</span>
                                                <%
                                                    }else{
                                                    %>
                                                    <span class=""><%= department%></span>
                                                    <%
                                                        }
                                                        %>
                                                    
                                            </li>
                                            <li class="text-dark">Designation:
                                                <%
                                                    if(designation == null){
                                                    %>
                                                <span class="text-muted">no</span>
                                                <%
                                                    }else{
                                                    %>
                                                    <span class=""><%= designation%></span>
                                                    <%
                                                        }
                                                        %>
                                            <li class="text-dark">date_joined: <%=admin_date_joined%></li>
                                            <li class="text-dark">experience: 
                                                <%
                                                    if(experience == null){
                                                    %>
                                                <span class="text-muted">no</span>
                                                <%
                                                    }else{
                                                    %>
                                                    <span class=""><%= experience %> years</span>
                                                    <%
                                                        }
                                                        %>
                                            <li class="text-dark">specialization:
                                                <%
                                                    if(specialization == null){
                                                    %>
                                                <span class="text-muted">no</span>
                                                <%
                                                    }else{
                                                    %>
                                                    <span class=""><%= specialization%></span>
                                                    <%
                                                        }
                                                        %>
                                        </ul>
                                    </div>
                                    <div class="role_form d-none" id="role_form">
                                        <form method="post" action="${pageContext.request.contextPath}/admin_profile_role" id="role_forms">
                                            <input type="hidden" value="<%=user_id%>" name="user_id">
                                            <ul class="text-dark d-flex flex-column gap-2">
                                                <li class="text-dark">Role: Admin</li>
                                                <li class="text-dark">Department: 
                                                    <%
                                                    if(department == null){
                                                    %>
                                                <input type="text" class="w-50 custom-input form-control d-inline" name="department" placeholder="eg. IT, HR"  required ></li>
                                                <%
                                                    }else{
                                                    %>
                                                <input type="text" class="w-50 custom-input form-control d-inline" name="department" value="<%=department%>" placeholder="eg. IT, HR"  required ></li>
                                                    <%
                                                        }
                                                        %>
                                                    
                                                <li class="text-dark ">Designation: 
                                                    <%
                                                    if(designation == null){
                                                    %>
                                                <input type="text" class="w-50 custom-input form-control d-inline" name="designation" placeholder="e.g., System Administrator" required > </li>
                                                <%
                                                    }else{
                                                    %>
                                                <input type="text" class="w-50 custom-input form-control d-inline" name="designation" placeholder="e.g., System Administrator" value="<%=designation%>" required > </li>
                                                    <%
                                                        }
                                                        %>
                                                    
                                                <li class="text-dark">date_joined: 26-01-14</li>
                                                <li class="text-dark">experience: 
                                                    <%
                                                    if(experience == null){
                                                    %>
                                                <input type="number" class="w-50 custom-input form-control d-inline" name="experience" placeholder="Enter total experience in years" required >
                                                <%
                                                    }else{
                                                    %>
                                                    <input type="number" class="w-50 custom-input form-control d-inline" name="experience" placeholder="Enter total experience in years" value="<%=experience%>" required >
                                                    <%
                                                        }
                                                        %>
                                                    
                                                </li>
                                                <li class="text-dark">specialization: 
                                                    <%
                                                    if(specialization == null){
                                                    %>
                                                <input type="type" class="form-control d-inline w-50" name="specialization" placeholder="Enter area of expertise (e.g., User Management, Security)" required></li>
                                                <%
                                                    }else{
                                                    %>
                                                <input type="type" class="form-control d-inline w-50" name="specialization" placeholder="Enter area of expertise (e.g., User Management, Security)" value="<%=specialization %>" required></li>
                                                    <%
                                                        }
                                                        %>
                                                    
                                            </ul>
                                            <div class="text-end d-flex gap-3 justify-content-end">
                                                <button class="custom-btn rounded" type="button" id="role_cancel-btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                       </form>
                                    </div>
                                    
                                    
                                </div>
                            </div>
                            
                            <div class="tab-pane" id="education" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <%
                                        if(hq == null && degree==null && yop==null){
                                        %>
                                        <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-mortarboard-fill"></i> Qualification:</b>
                                        <button class="custom-btn px-2 py-2 rounded" id="edu_add_btn"><i class="bi bi-plus-lg"></i> Add</button>
                                    </div>
                                    <div class="edu" id="edu">
                                        <p>no qualification added</p>
                                    </div>
                                        <%
                                        }else{
                                        %>
                                        <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-mortarboard-fill"></i> Qualification:</b>
                                        <button class="custom-btn px-2 py-2 rounded" id="edu_add_btn"><i class="bi bi-pencil-square"></i> edit</button>
                                    </div>
                                    <div class="edu" id="edu">
                                        <table class="table table-bordered">
                                            <tr>
                                              <th>Highest Qualification</th>
                                              <td><%= hq %></td>
                                            </tr>
                                            <tr>
                                              <th>Degree</th>
                                              <td><%= degree %></td>
                                            </tr>
                                            <tr>
                                              <th>Stream</th>
                                              <td><%= stream %></td>
                                            </tr>
                                            <tr>
                                              <th>University</th>
                                              <td><%= university %></td>
                                            </tr>
                                            <tr>
                                              <th>Year of Passing</th>
                                              <td><%= yop %></td>
                                            </tr>
                                          </table>
                                    </div>
                                        
                                        <%
                                        }
                                        %>
                                    
                                    <div class="edu_form d-none" id="edu_form">
                                        <form method="post" action="${pageContext.request.contextPath}/admin_profile_qualification" class="mt-3" id="edu_forms">
                                            <input type="hidden" value="<%=user_id%>" name="user_id">
                                            <div class="mb-3">
                                                <label class="form-label">Highest Qualification</label>
                                                <% if(hq == null )
                                                {
                                                %>
                                                <select class="form-control" name="highest_qualification"  required>
                                                    <option selected disabled>select highest qualification</option>
                                                    <option value="10th">10th standard</option>
                                                    <option value="12th">12th standard</option>
                                                    <option value="ug">undergraduate</option>
                                                    <option value="pg">postgraduate</option>
                                                    <option value="phd">phd</option>
                                                    <option value="other">other</option>
                                                </select>
                                                
                                                <% } else{
                                                %>
                                                
                                                    <select class="form-control" name="highest_qualification" required>
                                                    <option disabled <%= (hq==null)? "selected" : "" %>>select highest qualification</option>
                                                    <option value="10th" <%= "10th".equals(hq)? "selected" : "" %> >10th standard</option>
                                                    <option value="12th" <%= "12th".equals(hq)? "selected":"" %>>12th standard</option>
                                                    <option value="UG" <%= "UG".equals(hq)? "selected":"" %>>undergraduate</option>
                                                    <option value="PG" <%= "PG".equals(hq)? "selected":"" %>>postgraduate</option>
                                                    <option value="phd" <%= "phd".equals(hq)? "selected":"" %>>phd</option>
                                                    <option value="other" <%= "other".equals(hq)? "selected":"" %>>other</option>
                                                </select>
                                                    <% }
                                                    %>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Degree / Course Name</label>
                                                <% if(degree == null )
                                                {
                                                %>
                                                <input type="text" class="form-control"
                                                       name="degree"
                                                       placeholder="Enter degree or course name" required>
                                                 <%
                                                }else{
                                                %>
                                                <input type="text" class="form-control"
                                                       name="degree"
                                                       placeholder="Enter degree or course name" value="<%=degree%>" required>
                                                <%
                                                    }
                                                    %>
                                            </div>

                                            <!-- Stream / Specialization -->
                                            <div class="mb-3">
                                                <label class="form-label">Stream / Specialization</label>
                                                <% if(stream == null )
                                                {
                                                %>
                                                <input type="text" class="form-control"
                                                       name="stream"
                                                       placeholder="Enter stream or specialization" required>
                                                 <%
                                                    }else{
                                                    %>
                                                    <input type="text" class="form-control"
                                                       name="stream"
                                                       placeholder="Enter stream or specialization" value="<%=stream%>" required>
                                                    <%
                                                    }
                                                    %>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">University / Institute</label>
                                                <% if(university == null)
                                                {
                                                %>
                                                <input type="text" class="form-control"
                                                       name="university"
                                                       placeholder="Enter university or institute name" required>
                                                 <%
                                                    }else{
                                                    %>
                                                    <input type="text" class="form-control"
                                                       name="university"
                                                       placeholder="Enter university or institute name" value="<%= university %>" required>
                                                    <%
                                                    }
                                                    %>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Year of Passing</label>
                                                <% if(yop == null )
                                                {
                                                %>
                                                <input type="number" class="form-control"
                                                       name="year_of_passing"
                                                       placeholder="Enter year of passing (e.g., 2023)" required>
                                                   <%
                                                    }else{
                                                    %>
                                                     <input type="number" class="form-control"
                                                       name="year_of_passing"
                                                       placeholder="Enter year of passing (e.g., 2023)" value="<%=yop%>" required>
                                                     <%
                                                    }
                                                    %>
                                            </div>
                                            <div class="text-end">
                                                <button class="custom-btn rounded" type="button" id="edu_cancel_btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>

                                        </form>

                                        
                                    </div>
                                    
                                    
                                </div>
                            </div>
                            <div class="tab-pane" id="security" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-lock-fill"></i> security:</b> 
                                    </div>
                                    <div id="change_pwd">
                                        <button class="border-0 bg-white text-primary px-2 py-2 rounded" id="change_pwd_btn"><i class="bi bi-pencil-square"></i> change password</button>
                                    </div>
                                    <div class="px-4 border py-4 ps-5 mx-5 d-none" id="change_pwd_form">
                                        <form id="change_pwd_forms" method="post" action="${pageContext.request.contextPath}/admin_profile_security">
                                            <input type="hidden" value="<%=user_id%>" name="user_id">
                                            <div class="form-group py-2">
                                                <label class="form-label"> enter current password :</label>
                                                <input type="password" name="current_password"  class="form-control w-100" style="border: 1px solid black; border-left: 15px solid black;" required>
                                            </div>
                                            <div class="form-group py-2">
                                                <label class="form-label">enter new password :</label>
                                                <input type="password" name="new_password" class="form-control w-100" id="new_pass" style="border: 1px solid black; border-left: 15px solid black;" pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}" title="Password must be at least 8 characters and include uppercase, lowercase, number and special character" required>
                                            </div>
                                            <div class="form-group py-2">
                                                <label class="form-label">confirm new password :</label>
                                                <input type="password" name="confirm_password" class="form-control w-100" id="confirm_pass" style="border: 1px solid black; border-left: 15px solid black;" required>
                                            </div>
                                            <p id="pwd_error_msg" class="text-danger d-none">Passwords do not match. Please re-enter the same password.</p>
                                            <div class="text-end">
                                                <button class="custom-btn rounded" type="button" id="pwd_cancel_btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                        </form>
                                    </div>
                                    
                                </div>
                            </div>
                            <div class="tab-pane" id="permission" role="tabpanel">
                                <div class="card border-0 p-2">
                                    <div class="p-2 d-flex justify-content-between">
                                        <b class="p-2"><i class="bi bi-key"></i> permissions:</b>
                                        
                                    </div>
                                    <div>
                                        <p>No</p>
                                    </div>
                                    
                                </div>
                            </div>
                                        
                        </div>
                    </div>
                </div>
            </div>
            
            
        </div> 
    </div>
                    
                        <script>
                                        function show(element){
                                            element.classList.remove("d-none");
                                        }
                                        function hide(ele){
                                            ele.classList.add("d-none");
                                        }
                                        
                                        const pinfo_edit=document.getElementById("pinfo_edit");
                                        const pinfo=document.getElementById("pinfo");
                                        var edit=document.getElementById("p_info_edit_btn");
                                        edit.addEventListener("click", function(){
                                            show(pinfo_edit);
                                            hide(pinfo);
                                            hide(this);
                                        });
                                        
                                        var cancel_btn=document.getElementById("cancel-btn");
                                        cancel_btn.addEventListener("click", function(){
                                            show(pinfo);
                                            hide(pinfo_edit);
                                            show(edit);
                                            document.getElementById("profile_forms").reset();
                                        });
                                        
                                        const address=document.getElementById("address");
                                        const address_form=document.getElementById("address_form");
                                        var address_add=document.getElementById("address_add_btn");
                                        address_add.addEventListener("click", function(){
                                            show(address_form);
                                            hide(address);
                                            hide(this);     
                                        });
                                        
                                        var address_cancel=document.getElementById("address_cancel-btn");
                                        address_cancel.addEventListener("click", function(){
                                            show(address);
                                            hide(address_form);
                                            show(address_add);
                                            document.getElementById("address_forms").reset();
                                        });
                                        
                                         const role_info=document.getElementById("role_info");
                                         const role_form=document.getElementById("role_form");
                                         var role_edit=document.getElementById("role_edit_btn");
                                         role_edit.addEventListener("click", function(){
                                             show(role_form);
                                             hide(role_info);
                                             hide(this);
                                         });
                                         
                                         var role_cancel_btn=document.getElementById("role_cancel-btn");
                                         role_cancel_btn.addEventListener("click", function(){
                                             show(role_info);
                                             hide(role_form);
                                             show(role_edit);
                                             document.getElementById("role_forms").reset();
                                         });
                                         
                                         const edu=document.getElementById("edu");
                                         const edu_form=document.getElementById("edu_form");
                                         var edu_add_btn=document.getElementById("edu_add_btn");
                                         edu_add_btn.addEventListener("click", function(){
                                             show(edu_form);
                                             hide(edu);
                                             hide(this); 
                                         });
                                         
                                         var edu_cancel_btn=document.getElementById("edu_cancel_btn");
                                         edu_cancel_btn.addEventListener("click", function(){
                                             show(edu);
                                             show(edu_add_btn);
                                             hide(edu_form);
                                             document.getElementById("edu_forms").reset();
                                         });
                                         
                                         const change_pwd=document.getElementById("change_pwd");
                                         const change_pwd_form=document.getElementById("change_pwd_form");
                                         var change_pwd_btn=document.getElementById("change_pwd_btn");
                                         change_pwd_btn.addEventListener("click", function(){
                                             show(change_pwd_form);
                                             hide(change_pwd);
                                             hide(this);
                                         });
                                         
                                         document.getElementById("pwd_cancel_btn").addEventListener("click", function(){
                                            show(change_pwd);
                                            hide(change_pwd_form);
                                            show(change_pwd_btn);
                                            document.getElementById("change_pwd_forms").reset();
                                         });
                                         
                                         var new_pass=document.getElementById("new_pass");
                                         var confirm_pass=document.getElementById("confirm_pass");
                                         var pwd_error_line=document.getElementById("pwd_error_msg");
                                         confirm_pass.addEventListener("keyup", function(){
                                             if(this.value!==new_pass.value){
                                                 show(pwd_error_line);
                                             }
                                             else{
                                             hide(pwd_error_line);
                                         }
                                         });
                                         function previewImage(event) {
                                            const file = event.target.files[0];
                                            const previewBox = document.getElementById("previewBox");
                                            const previewImg = document.getElementById("previewImg");
                                            const saveBtn = document.getElementById("saveBtn");

                                            if (file) {
                                                const reader = new FileReader();
                                                reader.onload = function () {
                                                    previewImg.src = reader.result;
                                                    previewBox.classList.remove("d-none");
                                                    saveBtn.disabled = false;
                                                };
                                                reader.readAsDataURL(file);
                                            }
                                        }
                                         
                                         
                           </script>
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
    </body>