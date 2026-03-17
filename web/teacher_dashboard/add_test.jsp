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
               <div class="container-fluid my-4">
                <div class="row g-4">
                    <% 
                          int c_id=Integer.parseInt(request.getParameter("id"));
                          String sql2="select * from course where id=?";
                          PreparedStatement prt2=con.prepareStatement(sql2);
                          prt2.setInt(1, c_id);
                          ResultSet rst2=prt2.executeQuery();
                          while(rst2.next()){
                          String title=rst2.getString("name");
                            String des=rst2.getString("description");
                            String course_type=rst2.getString("course_type");
                            int prize=rst2.getInt("prize");
                            String img=rst2.getString("image");
                            String date=rst2.getString("created_date");
                        
                        
                        %>
                  <div class="col-lg-3">
                    <div class="card shadow border-0 rounded-4 p-3 h-100">
                      <h5 class="fw-bold mb-4">Course Panel</h5>

                      <div class="d-grid gap-3">
                          <a href="add_tutorial.jsp?id=<%=c_id%>" class="btn btn-primary rounded text-center">+ Add Tutorial</a>
                          <a href="add_test.jsp?id=<%=c_id%>" class="btn btn-success rounded">+ Add Test</a>
                          <a href="add_quize.jsp?id=<%=c_id%>" class="btn btn-warning rounded text-white">+ Add Quiz</a>
                      </div>

                      <hr>

                      <ul class="nav flex-column nav-pills gap-2">
                        <li class="nav-item">
                            <a class="nav-link rounded-pill" href="course_detail.jsp?id=<%=c_id%>">Overview</a>
                        </li>
                        <li class="nav-item">
                          <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#tutorials" type="button" role="tab" href="#tutorials">Tutorials</a>
                        </li>
                        <li class="nav-item">
                          <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#test" type="button" role="tab" href="#">Tests</a>
                        </li>
                        <li class="nav-item">
                          <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#quize" type="button" role="tab" href="#">Quizzes</a>
                        </li>
                        
                      </ul>
                    </div>
                  </div>

                  <div class="col-lg-9">
                    
                    
                          
                </div>

                </div>
              </div>

     <% }
     %>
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