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
                <div class="container mt-5">
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h5 class="mb-3">Latest Announcements</h5>
                                    <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#announcementModal">
                                        + Add Announcement
                                    </button>
                                </div>
                               

                                <div class="row p-4">
                                    

                                <%
                                try{



                                    String sql2 = "SELECT a.title, a.message, u.name FROM announcements a JOIN users u ON a.teacher_id=u.user_id WHERE a.isApprove=1 ORDER BY a.id DESC";

                                    PreparedStatement ps = con.prepareStatement(sql2);

                                    ResultSet rs = ps.executeQuery();

                                    if(!rs.next()){
                                %>

                                <p>No announcements available</p>

                                <%
                                    }else{

                                        do{

                                            String title = rs.getString("title");
                                            String message = rs.getString("message");
                                            String teacher = rs.getString("name");
                                %>

                                <div class="col-lg-12 mb-3">
                                    <div class="card shadow-sm">
                                        <div class="card-body">

                                            <h6 class="fw-bold"><%=title%></h6>

                                            <p class="mb-1"><%=message%></p>

                                            <small class="text-muted">Posted by <%=teacher%></small>

                                        </div>
                                    </div>
                                </div>

                                <%
                                        }while(rs.next());

                                    }

                                }catch(Exception e){
                                    out.println(e.getMessage());
                                }
                                %>

                                </div>

                            </div>

                            <div class="modal fade" id="announcementModal" tabindex="-1">
                                <div class="modal-dialog">
                                    <div class="modal-content">

                                        <div class="modal-header bg-success text-white">
                                            <h5 class="modal-title text-white">Add Announcement</h5>
                                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                        </div>

                                        <div class="modal-body">

                                      <form action="${pageContext.request.contextPath}/AddAnnouncementServlet" method="post">
                                          <input type="hidden" name="t_id" value="<%=user_id%>">
                                        <div class="mb-3">
                                            <label class="form-label">Title</label>
                                            <input type="text" class="form-control" name="title" required>
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label">Message</label>
                                            <textarea class="form-control" name="message" rows="4" required></textarea>
                                        </div>

                                        

                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                                                Cancel
                                            </button>
                                            <button type="submit" class="btn btn-success">
                                                Post Announcement
                                            </button>
                                        </div>
                                        </div>
                                    </form>

                                        

                                        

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
</body>