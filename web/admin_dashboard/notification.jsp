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
    <div class="row bg-dark p-2 full_page_row min-vh-100 h-100"  >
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
        <div class="col-lg-10 p-3 bg-white border rounded h-auto ps-5">
            <div class="row px-5">
                <div class=" p-2 col-sm-12">
                    <h6 class="text-dark py-3">Recent register users</h6>
                    <div class="table-responsive">
                <% 
                    try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                            String sql = "SELECT * FROM users WHERE role IS NULL AND isApprove IS NULL";
                            PreparedStatement prt=con.prepareStatement(sql);
                            ResultSet rst=prt.executeQuery();
                            
                            if(!rst.next()){
                    
                    %>
                    <p>no users found!</p>
                    <%
                        
                        }
                        else{
%>
                        <table class="table table-bordered table-hover p-2  align-middle shadow">
                            <thead>
                                <tr>
                                    <th>id</th>
                                    <th>name</th>
                                    <th>email</th>
                                    <th>contact</th>
                                    <th>approve</th>
                                </tr>
                            </thead>
                            
<%

                            do{
                            int id=rst.getInt("user_id");
                            String uname=rst.getString("name");
                            String email=rst.getString("email");
                            String contact=rst.getString("contact");
%> 
<tr>
                                    <td><%= id %></td>
                                    <td><%= uname %></td>
                                    <td><%= email %></td>
                                    <td><%= contact %></td>
                                    <td>
                                        <button class="custom-btn rounded" data-bs-toggle="modal" data-bs-target="#user-modal" data-name="<%=email%>" data-id="<%=id%>">approve</button>
                                    </td>
                                </tr>
                       <div class="modal fade" id="user-modal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-hidden="true" aria-labelledby="approve_user">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <p class="modal-title text-dark fw-bolder" id="approve_user_label">Approve the user</p>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    <form class="form" action="${pageContext.request.contextPath}/user_approval" method="post">
                                        <div class="from-group py-1">
                                            <label class="form-label">user name:</label>
                                            <input type="text" name="name" class="form-control"  id="modal-email" required>
                                        </div>
                                        <div class="from-group py-1 pb-3">
                                            <label class="form-label">select role:</label>
                                            <select class="form-control" name="role" required>
                                                <option selected disabled>select role for user</option>
                                                <option value="admin">admin</option>
                                                <option value="teacher">teacher</option>
                                                <option value="student">student</option>
                                            </select>
                                        </div>
                                        <button type="submit" class="custom-btn">approve</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
              
<%                          
                            }while(rst.next());
%>
                            
                        </table>
<%
                        }                           
                        } catch (Exception e) {
                        PrintWriter pw=response.getWriter();
                        pw.println(e.getMessage());
                        }
                    %>        
                    </div>
                </div>
            </div>
                    <div class="row py-3 px-5">
                        <h6 class="py-2 text-dark">Approve announcements</h6>
                         <% 
                             try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                                    String sql="select a.id, a.title, a.message, u.name from announcements a join users u on a.teacher_id=u.user_id where a.isApprove is NULL";
                                    PreparedStatement prt=con.prepareStatement(sql);
                                    ResultSet rst=prt.executeQuery();
                                    if(!rst.next()){
                                    %>
                            <p>no recent announcements found!</p>
                                    <%
                                    }else{
                                        %>
                         <table class="table table-bordered table-hover p-2  align-middle shadow">
                            <thead>
                                           
                                <tr>
                                    <th>id</th>
                                    <th>Topic</th>
                                    <th>announcement</th>
                                    <th>uploded by</th>
                                    <th>approve</th>
                                </tr>
                            </thead>
                            <tbody>
                                 <%
                                            do{
                                                int id=rst.getInt("id");
                                                String topic=rst.getString("title");
                                                String message=rst.getString("message");
                                                String tname=rst.getString("name");
                                           %>
                                
                                <tr>
                                    <td><%=id%></td>
                                    <td><%=topic%></td>
                                    <td><%=message%></td>
                                    <td><%=tname%></td>
                                    <td>
                                        <button type="button" class="btn custom-btn rounded" data-bs-toggle="modal" data-title="<%=topic%>" data-message="<%=message%>" data-id="<%=id%>" data-bs-target="#announcement-modal" >approve</button>
                                    </td>
                                </tr>
                                <%
                                            }while(rst.next());
                                        }
                                        } catch (Exception e) {
                                            PrintWriter pw=response.getWriter();
                                            pw.println(e.getMessage());
                                 }
                                    %>
                            </tbody>
                    </div>
                    <div class="modal fade" id="announcement-modal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-hidden="true" aria-labelledby="approve_user">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <p class="modal-title text-dark fw-bolder" id="approve_user_label">Approve announcement</p>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    <form class="form" action="${pageContext.request.contextPath}/announcement_approval" method="post">
                                        <input type="hidden" name="id" id="modal-id">
                                        <div class="from-group py-1">
                                            <label class="form-label">Topic</label>
                                            <input type="text" name="topic" class="form-control"  id="modal-title" required>
                                        </div>
                                         <div class="from-group py-1 pb-3">
                                            <label class="form-label">announcement</label>
                                            <textarea  rows="5" name="announcement" class="form-control"  id="modal-message" required></textarea>
                                        </div>
                                        <button type="submit" class="custom-btn rounded">approve</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
        </div>
    <script>
    var modal=document.getElementById("user-modal");
    modal.addEventListener('show.bs.modal',function(event){
       var button=event.relatedTarget;
       var name=button.getAttribute('data-name');
       document.getElementById('modal-email').value=name;
        
    });
    var modal2=document.getElementById("announcement-modal");
    modal2.addEventListener('show.bs.modal',function(event){
       var button=event.relatedTarget;
       var id=button.getAttribute('data-id');
       document.getElementById('modal-id').value=id;
       var title=button.getAttribute('data-title');
       document.getElementById('modal-title').value=title;
       var message=button.getAttribute('data-message');
       document.getElementById('modal-message').value=message;
        
    });
    
</script>
    </body>
</html>
