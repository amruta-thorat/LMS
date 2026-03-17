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
<body >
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
                    <ul class="nav flex-column ">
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
                            <a class="nav-link text-white py-2" href="all_test.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">test</span>
                            </a>
                        </li>
                       
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">practice</span>
                            </a>
                        </li>
                        
                        
                        
                        <li class="nav-item">
                            <a class="nav-link text-white " href="#">
                                <i class="bi bi-clipboard-data"></i>
                                <span class="ps-2">results</span>
                            </a>
                        </li>
                       
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-graph-up-arrow"></i>
                                <span class="ps-2">Your progress</span>
                            </a>
                        </li>
                        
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
            <div class="col-lg-10 bg-white rounded shadow dashboard-content" style="border-radius: var(--border-radius-large); ">
                <div class="row p-3">
                    <div class="col-6">
                        <h6 class="text-primary pt-2">Welcome back! Amruta</h6>
                    </div>
                    <div class="col-5">
                        <div class="search-box" style="position:relative;">
                            <input type="text" class="search-bar w-lg-50 w-100" id="course-search" placeholder="search here..." style="position:absolute; padding:8px 50px; border-radius: 10px">
                            <i class="bi bi-search" style="position:absolute; z-index: 2; top:10px; left: 26px"></i>
                        </div>
                    </div>
                    <div class="col-1 fs-4">
                        <i class="bi bi-bell-fill"></i>
                    </div>
                </div>
                <hr>
                <div class="row p-5">
                    <h6 class="text-dark pb-2">All courses</h6>
                    <% 
                        try {
                               
                               String sql1="select * from course";
                               PreparedStatement prt1=con.prepareStatement(sql1);
                               ResultSet rst1=prt1.executeQuery();
                               while(rst1.next()){
                               int course_id=rst1.getInt(1);
                               int teacher_id=rst1.getInt(2);
                               String cname=rst1.getString(3);
                               String ctype=rst1.getString(5);
                               String img=rst1.getString(8);
                         %>
                         
                    <div class="row my-2 border border-dark  rounded  align-items-center" style="width:750px">
                        <div class="col-2">
                           <img src="../images/<%=img%>" class="avatar-image" alt="alt"/> 
                        </div>
                        <div class="col-3">
                           <b><%=cname%></b> 
                        </div>
                        <div class="col-3">
                           <p>mr. atul ravte</p> 
                        </div>
                        <div class="col-2">
                           <p><%=ctype %></p> 
                        </div>
                        <div class="col-2">
                            <a class="btn " href="course_detail.jsp?id=<%=course_id%>"><i class="bi bi-chevron-right text-dark fw-5 fs-4"></i>  </a>
                        </div>
                        
                        
                    </div>
                    <%
                        }
                            } catch (Exception e) {
                            
                                pw.println(e.getMessage());
                            }
                            

                        %>
                </div>
            </div>
        </div>
                 
    </div>
           <%
        }
        }catch(Exception e){
        }
                          
        %>  
</body>
