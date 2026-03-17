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
<body>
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
                          int user_id=rst.getInt("user_id");
                          String contact=rst.getString("contact");
                          %>
    <%  
                          String sql3="select * from student_profile where user_id=?";
                          PreparedStatement prt3=con.prepareStatement(sql3);
                          prt3.setInt(1, user_id);
                          ResultSet rst3=prt3.executeQuery();
                          while(rst3.next()){
                          String dob=rst3.getString("dob");
                          String gender=rst3.getString("gender");
                          String address_line=rst3.getString("address_line");
                          String city=rst3.getString("city");
                          String taluka=rst3.getString("taluka");
                          String district=rst3.getString("district");
                          String state=rst3.getString("state");
                          String pincode=rst3.getString("pincode");
                          String sclass=rst3.getString("class");
                          String sem=rst3.getString("semester");
                          String clg=rst3.getString("clg_name");
                          String syear=rst3.getString("start_year");
                          String eyear=rst3.getString("end_year");
        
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
                <h6 class="text-dark pb-3">Hii sharuu !</h6>
                    <div class="row h-auto">
                        <div class="col-lg-3 p-2 h-auto">
                            <div class="profile-pic p-2 py-3 text-center border shadow ">
                                <div class="text-end mb-0 pb-0">
                                    <button class="custom-btn p-1" data-bs-toggle="modal" data-bs-target="#profile-img"><i class="bi bi-pencil-square"></i></button>
                                </div>
                                <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" alt="alt" class="avatar-image-large border-dark"/>
                                <p class="pt-1 pb-0 text-dark">sharuu</p>
                                <p class="pt-0">BCS TY</p>

                            </div>
                        </div>
                        <div class="col-lg-9 p-2 h-auto">
                            <div class="card shadow p-4 border">
                                <ul class="nav nav-tabs nav-tabs-top nav-wrapper overflow-auto flex-nowrap d-flex py-3 border border-start-0 border-end-0"   >
                                    <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                        <button class="btn btn-outline-dark active " id="pinfo_tab" data-bs-toggle="tab" data-bs-target="#p_info" type="button" role="tab">personal information</button>
                                    </li>
                                    <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                        <button class="btn btn-outline-dark" id="education_tab" data-bs-toggle="tab" data-bs-target="#education" type="button" role="tab">Education</button>
                                    </li>
                                    <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                        <button class="btn btn-outline-dark" id="skills_tab" data-bs-toggle="tab" data-bs-target="#skills" type="button" role="tab">Skills and interest</button>
                                    </li>
                                    <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                        <button class="btn btn-outline-dark" id="pinfo_tab" data-bs-toggle="tab" data-bs-target="#security" type="button" role="tab">security</button>
                                    </li>
                                    <li class="nav-item px-2 flex-shrink-0" role="presentation">
                                        <button class="btn btn-outline-dark" id="permission_tab" data-bs-toggle="tab" data-bs-target="#permission" type="button" role="tab">permission</button>
                                    </li>

                                </ul>
                                <div class="tab-content">
                                    <div class="tab-pane fade-show active p-4" id="p_info">
                                      <div id="show_pinfo">
                                        <div class="d-flex justify-content-between">
                                            <h6 class="text-dark">Personal information</h6>
                                            <button class="btn custom-btn px-2 py-2 rounded" id="pinfo_edit_btn"><i class="bi bi-pencil-square"></i>Edit</button>
                                        </div>
                                        <table class="table border my-2">
                                            <tr>
                                                <td class="text-muted">Name</td>
                                                <td><%=sname%></td>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">Email id</td>
                                                <td><%=name%></td>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">Contact</td>
                                                <td><%=contact%></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">date of birth</td>
                                                <% if(dob == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=dob%></td>
                                                <% }
                                                %>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">gender</td>
                                                <% if(gender == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=gender%></td>
                                                <% }
                                                %>
                                            </tr>
                                        </table>
                                        <h6 class="text-dark">Address</h6>
                                        <table class="table border my-2">
                                            <tr>
                                                <td class="text-muted">Address Line</td>
                                                <% if(address_line == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=address_line%></td>
                                                <% }
                                                %>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">City</td>
                                                <% if(city == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=city%></td>
                                                <% }
                                                %>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">Taluka</td>
                                                <% if(taluka == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=taluka%></td>
                                                <% }
                                                %>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">District</td>
                                                <% if(district == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=district%></td>
                                                <% }
                                                %>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">State</td>
                                                <% if(state == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=state%></td>
                                                <% }
                                                %>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">pin code</td>
                                                <% if(pincode == null){
                                                %>
                                                <td>not added</td>
                                                <% 
                                                    }else{
                                                    %>
                                                <td><%=pincode%></td>
                                                <% }
                                                %>
                                            </tr>
                                        </table>
                                       </div>
                                            <div id="edit_pinfo" class="d-none">
                                                <div class="d-flex justify-content-between">
                                            <h6 class="text-dark">Personal information</h6>
                                            
                                        </div>
                                        <table class="table border my-2">
                                            <form method="post" action="${pageContext.request.contextPath}/student_profile">
                                                <input type="hidden" name="user_id" value="<%=user_id%>">
                                            <tr>
                                                <td class="text-muted">Name</td>
                                                <td><%=sname%></td>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">Email id</td>
                                                <td><%=name%></td>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">Contact</td>
                                                <td><%=contact%></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">date of birth</td>
                                                <td><input type="date" class="form-control" name="dob" placeholder="select your date of birth"></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">gender</td>
                                                <td><input type="radio" name="gender" value="female" class="form-check-input"> Female
                                                <input type="radio" name="gender" value="male" class="form-check-input ms-3"> male</td>
                                            </tr>
                                        </table>
                                        <h6 class="text-dark">Address</h6>
                                        <table class="table border my-2">
                                            <tr>
                                                <td class="text-muted">Address Line</td>
                                                <td><input type="text" class="form-control" name="address_line" placeholder="address line"></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">City</td>
                                                <td><input type="text" class="form-control" name="city" placeholder="your city"></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">Taluka</td>
                                                <td><input type="text" class="form-control" name="taluka" placeholder="your taluka/division"></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">District</td>
                                                <td><input type="text" class="form-control" name="district" placeholder="your district"></td>
                                            </tr> 
                                            <tr>
                                                <td class="text-muted">State</td>
                                                <td><input type="text" class="form-control" name="state" placeholder="enter your state"></td>
                                            </tr>
                                            <tr>
                                                <td class="text-muted">pin code</td>
                                                <td><input type="text" class="form-control" name="pincode" placeholder="enter your pincode"></td>
                                            </tr>
                                            
                                        
                                        </table>
                                            <div class="text-end d-flex gap-3 justify-content-end">
                                                <button class="custom-btn rounded" type="button" id="cancel-btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>
                                            
                                        </form>
                                       </div>
                                    </div>
                                            
                                    <div class="tab-pane p-4" id="education">
                                        <div id="edu_info" class="">
                                            <div class="d-flex justify-content-between">
                                                <h6 class="text-dark">Your Education :</h6>
                                                <button class="btn custom-btn px-2 py-2 rounded" id="edu_edit_btn"><i class="bi bi-pencil-square"></i>Edit</button>
                                            </div>
                                            <%
                                                if(sclass == null && sem ==null){
                                                %>
                                                <p>no details added</p>
                                                <%
                                                    }else{
                                                    %>
                                            <ul class="list-unstyled text-dark">
                                                <li class="text-dark py-1">
                                                    <%=sclass%> | <%=sem%>
                                                </li>
                                                <li class="text-dark py-1"><%=clg%></li>
                                                <li class="text-dark py-1"><%=syear%>-<%=eyear%></li>
                                            </ul>
                                                    <%
                                                        }
                                                        %>
                                        </div>
                                        <div id="edu_info_edit" class="d-none">
                                            <h6 class="text-dark pb-3">Your Education :</h6>
                                            
                                            <form class="p-4 shadow rounded-4 bg-white" method="post" action="${pageContext.request.contextPath}/student_education">

                                                <input type="hidden" name="user_id" value="<%=user_id%>">
                                            <div class="mb-3">
                                                <label class="form-label">Class</label>
                                                <% if(sclass==null){
                                                %>   
                                                <input type="text" class="form-control" name="class" placeholder="Enter Class (e.g., BSc Computer Science)" required>
                                                <% }else{
                                                %>
                                                <input type="text" class="form-control" name="class" value="<%=sclass%>" required>
                                                <%
                                                    }
                                                    %>
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label">Semester</label>
                                                <select class="form-select" name="sem" required>
                                                    <option value="">Select Semester</option>
                                                    <option>Semester 1</option>
                                                    <option>Semester 2</option>
                                                    <option>Semester 3</option>
                                                    <option>Semester 4</option>
                                                    <option>Semester 5</option>
                                                    <option>Semester 6</option>
                                                </select>
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label">College Name</label>
                                                <% if(clg==null){
                                                %>
                                                <input type="text" class="form-control" name="clg" placeholder="Enter College Name" required>
                                                <% }else{
                                                %>
                                                <input type="text" class="form-control" name="clg" value="<%=clg%>" required>
                                                <%
                                                    }
                                                    %>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Starting Year</label>
                                                    <% if(syear==null){
                                                %>
                                                    <input type="number" class="form-control" name="start_year" min="2000" max="2100" placeholder="e.g., 2023" required>
                                                    <% }else{
                                                %>
                                                <input type="number" class="form-control" name="start_year" min="2000" max="2100" value="<%=syear%>" required>
                                                    <%
                                                    }
                                                    %>
                                                </div>

                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label">Ending Year</label>
                                                    <% if(eyear==null){
                                                %>
                                                    <input type="number" class="form-control" name="end_year" min="2000" max="2100" placeholder="e.g., 2026" required>
                                                    <% }else{
                                                %>
                                                <input type="number" class="form-control" name="end_year" min="2000" max="2100" value="<%=eyear%>" required>
                                                <%
                                                    }
                                                    %>
                                                </div>
                                            </div>
                                            <div class="d-flex gap-2 justify-content-end">
                                                <button class="custom-btn rounded" type="button" id="edu_cancel_btn">cancel <i class="bi bi-x"></i></button>
                                                <button class="custom-btn rounded" type="submit">Save <i class="bi bi-save"></i></button>
                                            </div>

                                            </form>
                                        </div>
                                    </div>
                                    <div class="tab-pane p-4" id="skills">
                                        <div>
                                            <h6 class="text-dark">skills</h6>
                                            <ul class="nav gap-2 mt-2">
                                                <li class=" px-2 py-2 rounded text-dark fw-bold" style="border:3px solid var(--custom-btn-bg-color)">smart work <button class="bg-white border-0" onclick="deleteSkill('smart work')"><i class="bi bi-x"></i></button></li>
                                                <li class=" px-2 py-2 rounded text-dark fw-bold" style="border:3px solid var(--custom-btn-bg-color)">Good communication <button class="bg-white border-0" onclick="deleteSkill('smart work')"><i class="bi bi-x"></i></button></li>
                                                <li class=" px-2 py-2 rounded text-dark fw-bold" style="border:3px solid var(--custom-btn-bg-color)">patience <button class="bg-white border-0" onclick="deleteSkill('smart work')"><i class="bi bi-x"></i></button></li>
                                                
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="tab-pane" id="security">
                                        <div class="p-2 d-flex justify-content-between">
                                            <b class="p-2"><i class="bi bi-lock-fill"></i> security:</b> 
                                        </div>
                                        <div id="change_pwd">
                                            <button class="border-0 bg-white text-primary px-2 py-2 rounded" id="change_pwd_btn"><i class="bi bi-pencil-square"></i> change password</button>
                                        </div>
                                        
                                    </div>
                                    <div class="tab-pane" id="permission">
                                        permission
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
            </div>     
        </div>
    </div>
        <script>
                function show(dets){
                    dets.classList.remove("d-none");
                }
                function hide(dets){
                    dets.classList.add("d-none");
                }
                var show_pinfo=document.getElementById("show_pinfo");
                var edit_pinfo=document.getElementById("edit_pinfo");
                var pinfo_edit_btn=document.getElementById("pinfo_edit_btn");
                pinfo_edit_btn.addEventListener("click",function(){
                    show(edit_pinfo);
                    hide(show_pinfo);
                });
                document.getElementById("cancel-btn").addEventListener("click",function(){
                    show(show_pinfo);
                    hide(edit_pinfo);
                });
                
                var education_info=document.getElementById("edu_info");
                var education_edit=document.getElementById("edu_info_edit");
                var edu_btn=document.getElementById("edu_edit_btn");
                edu_btn.addEventListener("click", function(){
                   show(education_edit);
                   hide(education_info);
                });
                document.getElementById("edu_cancel_btn").addEventListener("click", function(){
                   show(education_info);
                   hide(education_edit);
                });
            </script>
                                            
     <%
         }
        }
        }catch(Exception e){
        }
                          
        %> 
        
</body>
