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
                            <a class="nav-link text-white py-2" href="practice.jsp">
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
            <div class="col-lg-10 bg-white rounded shadow dashboard-content p-4" style="border-radius: var(--border-radius-large); ">
                
                <h6 class="text-center py-2 text-dark">Leader Board</h6>
                <div class="row px-lg-5 py-4">
                    <div class="col-4 d-flex justify-content-end align-items-end pt-5 ">
                        <div class="card shadow text-center position-relative" style="width:220px">
                               
                                <div class="p-3  d-inline-block rounded-circle w-auto h-auto position-absolute z-1 top-0 start-50 translate-middle" >
                                    <i class="bi bi-trophy-fill" style="color:#C0C0C0; font-size: 80px"></i>
                                </div>
                                <div class="position-absolute top-0 start-50 translate-middle z-3" style="margin-top: -10px">
                                    <span class="badge bg-dark rounded-circle p-2 fs-6">2</span>
                                </div>
                                <div style="padding-top: 50px">
                                    <img src="../images/businessman-sitting-by-table-cafe.jpg" class="avatar-image" alt="alt"/>
                                    <p>sonam pathe</p>
                                </div>
                            
                        </div>
                    </div>
                    <div class="col-4 d-flex justify-content-center align-items-center">
                        <div class="card shadow text-center position-relative" style="width:220px">
                                <div class="p-3  d-inline-block rounded-circle w-auto h-auto position-absolute top-0 start-50 translate-middle" >
                                    <i class="bi bi-trophy-fill" style="color:#FFD700; font-size: 80px"></i>
                                </div>
                                <div class="position-absolute top-0 start-50 translate-middle z-3" style="margin-top: -10px">
                                    <span class="badge bg-dark rounded-circle p-2 fs-6">1</span>
                                </div>
                                <div style="padding-top: 50px">
                                    <img src="../images/businessman-sitting-by-table-cafe.jpg" class="avatar-image" alt="alt"/>
                                    <p>sonam pathe</p>
                                </div>
                            
                        </div>
                    </div>
                    <div class="col-4 d-flex  justify-content-start align-items-start pt-5">
                        <div class="card shadow text-center position-relative" style="width:220px">
                                <div class="p-3  d-inline-block rounded-circle w-auto h-auto position-absolute top-0 start-50 translate-middle" style="">
                                    <i class="bi bi-trophy-fill" style="color:#CD7F32; font-size: 80px"></i>
                                </div>
                                <div class="position-absolute top-0 start-50 translate-middle z-3" style="margin-top: -10px">
                                    <span class="badge bg-dark rounded-circle p-2 fs-6">3</span>
                                </div>
                                <div style="padding-top: 50px">
                                    <img src="../images/businessman-sitting-by-table-cafe.jpg" class="avatar-image" alt="alt"/>
                                    <p>sonam pathe</p>
                                </div>
                            
                        </div>
                    </div>
                </div>
                <div class="row px-4 py-4">
                      <div class="table-responsive">
                        <table class="table table-hover align-middle text-center mb-0">

                            <thead class="table-light">
                                <tr>
                                    <th>Rank</th>
                                    <th>Profile</th>
                                    <th>Name</th>
                                    <th>Course</th>
                                    <th>Points</th>
                                </tr>
                            </thead>

                            <tbody>

                                <tr>
                                    <td class="fw-bold text-primary">4</td>
                                    <td>
                                        <img src="https://i.pravatar.cc/40?img=4"
                                             class="rounded-circle"
                                             width="40"
                                             height="40">
                                    </td>
                                    <td>Riya Sharma</td>
                                    <td>BSc Computer Science</td>
                                    <td class="fw-semibold">880</td>
                                </tr>

                                <tr>
                                    <td class="fw-bold text-primary">5</td>
                                    <td>
                                        <img src="https://i.pravatar.cc/40?img=5"
                                             class="rounded-circle"
                                             width="40"
                                             height="40">
                                    </td>
                                    <td>Aarav Patel</td>
                                    <td>BCA</td>
                                    <td class="fw-semibold">850</td>
                                </tr>

                                <tr>
                                    <td class="fw-bold text-primary">6</td>
                                    <td>
                                        <img src="https://i.pravatar.cc/40?img=6"
                                             class="rounded-circle"
                                             width="40"
                                             height="40">
                                    </td>
                                    <td>Neha Singh</td>
                                    <td>BSc IT</td>
                                    <td class="fw-semibold">830</td>
                                </tr>

                                <tr>
                                    <td class="fw-bold text-primary">7</td>
                                    <td>
                                        <img src="https://i.pravatar.cc/40?img=7"
                                             class="rounded-circle"
                                             width="40"
                                             height="40">
                                    </td>
                                    <td>Aditya Rao</td>
                                    <td>BSc Data Science</td>
                                    <td class="fw-semibold">800</td>
                                </tr>
                                <tr>
                                    <td class="fw-bold text-primary">8</td>
                                    <td>
                                        <img src="https://i.pravatar.cc/40?img=4"
                                             class="rounded-circle"
                                             width="40"
                                             height="40">
                                    </td>
                                    <td>Riya Sharma</td>
                                    <td>BSc Computer Science</td>
                                    <td class="fw-semibold">880</td>
                                </tr>
                                <tr>
                                <td class="fw-bold text-primary">9</td>
                                <td>
                                    <img src="https://i.pravatar.cc/40?img=5"
                                         class="rounded-circle"
                                         width="40"
                                         height="40">
                                </td>
                                <td>Aarav Patel</td>
                                <td>BCA</td>
                                <td class="fw-semibold">850</td>
                            </tr>

                            <tr>
                                <td class="fw-bold text-primary">10</td>
                                <td>
                                    <img src="https://i.pravatar.cc/40?img=6"
                                         class="rounded-circle"
                                         width="40"
                                         height="40">
                                </td>
                                <td>Neha Singh</td>
                                <td>BSc IT</td>
                                <td class="fw-semibold">830</td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>     
        </div>
    </div>
     <%
        }
        }catch(Exception e){
        }
                          
        %>  
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
