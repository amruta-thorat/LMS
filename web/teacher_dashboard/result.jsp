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

                           <ul class="nav nav-tabs" id="resultTabs" role="tablist">
                               <li class="nav-item" role="presentation">
                                   <button class="nav-link active"
                                           id="test-tab"
                                           data-bs-toggle="tab"
                                           data-bs-target="#test"
                                           type="button"
                                           role="tab">
                                       Test Results
                                   </button>
                               </li>
                               
                               <li class="nav-item" role="presentation">
                                   <button class="nav-link"
                                           id="assignment-tab"
                                           data-bs-toggle="tab"
                                           data-bs-target="#assignment"
                                           type="button"
                                           role="tab">
                                       Assignment Results
                                   </button>
                               </li>

                               

                               <li class="nav-item" role="presentation">
                                   <button class="nav-link"
                                           id="quiz-tab"
                                           data-bs-toggle="tab"
                                           data-bs-target="#quiz"
                                           type="button"
                                           role="tab">
                                       Quiz Results
                                   </button>
                               </li>

                           </ul>
                           <div class="tab-content mt-4" id="resultTabsContent">

                               <div class="tab-pane fade" id="assignment" role="tabpanel">
                                   <div class="card shadow">
                                       <div class="card-body table-responsive">
                                           <table class="table table-bordered table-striped table-hover text-center align-middle">
                                               <thead class="table-dark">
                                                   <tr>
                                                       <th>Student ID</th>
                                                       <th>Name</th>
                                                       <th>Assignment Title</th>
                                                       <th>Marks</th>
                                                       <th>Status</th>
                                                   </tr>
                                               </thead>
                                               <tbody>
                                                   <tr>
                                                       <td>STU001</td>
                                                       <td>John Doe</td>
                                                       <td>Java OOP</td>
                                                       <td>85 / 100</td>
                                                       <td><span class="badge bg-success">Evaluated</span></td>
                                                   </tr>
                                                   <tr>
                                                       <td>STU002</td>
                                                       <td>Jane Smith</td>
                                                       <td>Java OOP</td>
                                                       <td>-</td>
                                                       <td><span class="badge bg-warning text-dark">Pending</span></td>
                                                   </tr>
                                               </tbody>
                                           </table>
                                       </div>
                                   </div>
                               </div>

                               <div class="tab-pane fade show active" id="test" role="tabpanel">
                                   <div class="container p-2">
                                            <h6 class="text-center pb-3 text-primary">Test Report</h6>
                                            <%
                                                        String selectedTestId = request.getParameter("test_id");

                                                        String sql2="select test_id, topic, date from test where teacher_id=?";
                                                        PreparedStatement prt2=con.prepareStatement(sql2);
                                                        prt2.setInt(1, user_id);
                                                        ResultSet rst2=prt2.executeQuery();
                                                        %>


                                            <div class="row">
                                            <form method="get">
                                            <div class="row">
                                                <div class="col-6">
                                                    <select name="test_id" class="form-control d-block mx-5" required>
                                                        <option value="">Select Topic & Date</option>
                                                        <%
                                                        while(rst2.next()){
                                                            int test_id=rst2.getInt("test_id");
                                                            String topic=rst2.getString("topic");
                                                            String date=rst2.getString("date");
                                                        %>
                                                            <option value="<%=test_id%>"
                                                                <%= (selectedTestId!=null && selectedTestId.equals(String.valueOf(test_id))) ? "selected":"" %>>
                                                                <%=topic%> - <%=date%>
                                                            </option>
                                                        <%
                                                        }
                                                        %>
                                                    </select>
                                                </div>
                                                <div class="col-6">
                                                    <button type="submit" class="btn btn-primary">Filter</button>
                                                </div>
                                            </div>
                                            </form>
                                                    <%
                                                        int testId = 0;

                                                        String param = request.getParameter("test_id");

                                                        if(param != null && !param.equals("")){
                                                            testId = Integer.parseInt(param);
                                                        }
                                                        %>
                                            </div>
                                                    <% 

                                                        String sql3="SELECT u.user_id, u.name, COUNT(r.qno) AS q_attempt, SUM(CASE WHEN r.marks > 0 THEN 1 ELSE 0 END) AS q_correct, SUM(r.marks) AS total_marks, t.date FROM users u JOIN st_test_result r ON u.email = r.stid JOIN test t ON r.testid = t.test_id WHERE r.testid = ? GROUP BY u.user_id, u.name, t.date;";
                                                        PreparedStatement prt3=con.prepareStatement(sql3);
                                                        prt3.setInt(1,testId);
                                                        ResultSet rst3=prt3.executeQuery();
                                                        %>
                                            <div class="py-5">
                                                <table class="table table-striped table-bordered  table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>id</th>
                                                            <th> student name</th>
                                                            <th>question attempt</th>
                                                            <th>correct questions</th>
                                                            <th>marks</th>

                                                            <th>test date</th>
                                                            <th>view</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% 
                                                            while(rst3.next()){
                                                            int id=rst3.getInt("user_id");
                                                            String sname=rst3.getString("name");
                                                            int q_attempt=rst3.getInt("q_attempt");
                                                            int q_correct=rst3.getInt("q_correct");
                                                            int total_marks=rst3.getInt("total_marks");
                                                            String date=rst3.getString("date");
                                                            %>

                                                        <tr>
                                                            <td><%=id %></td>
                                                            <td><%=sname%></td>
                                                            <td><%=q_attempt%></td>
                                                            <td class="text-success fw-bold"><%=q_correct%></td>
                                                            <td><span class="badge bg-primary"><%=total_marks%></span></td>

                                                            <td><%=date%></td>
                                                            <td>
                                                                <button href="#" class="btn btn-sm btn-info" data-bs-toggle="modal" data-bs-target="#test_report">View</button>
                                                            </td>
                                                        </tr>
                                                        <%
                                                            }
                                                            %>



                                                    </tbody>
                                                </table>
                                            </div>
                                            <div class="modal fade" id="test_report">
                                                <div class="modal-dialog">
                                                    <div class="modal-content">
                                                        <div class="modal-header">
                                                            <div class="modal-title">Amruta Thorat</div>
                                                            <button class="btn btn-close" data-bs-dismiss="modal"></button>
                                                        </div>
                                                        <div class="modal-body">
                                                            <h5 class="text-success">Correct Questions</h5>
                                                            <ul class="list-group mb-4">
                                                                <li class="list-group-item">1. What is JVM?</li>
                                                                <li class="list-group-item">2. What is OOP?</li>
                                                                <li class="list-group-item">3. Explain inheritance.</li>
                                                            </ul>

                                                            <!-- Incorrect Questions -->
                                                            <h5 class="text-danger">Incorrect Questions</h5>
                                                            <ul class="list-group">
                                                                <li class="list-group-item">4. What is multithreading?</li>
                                                                <li class="list-group-item">5. What is polymorphism?</li>
                                                            </ul>



                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                               </div>

                               <div class="tab-pane fade" id="quiz" role="tabpanel">
                                   <div class="card shadow">
                                       <div class="card-body table-responsive">
                                           <table class="table table-bordered table-striped table-hover text-center align-middle">
                                               <thead class="table-dark">
                                                   <tr>
                                                       <th>Student ID</th>
                                                       <th>Name</th>
                                                       <th>Quiz Title</th>
                                                       <th>Score</th>
                                                       <th>Status</th>
                                                   </tr>
                                               </thead>
                                               <tbody>
                                                   <tr>
                                                       <td>STU003</td>
                                                       <td>Michael Brown</td>
                                                       <td>Database Quiz</td>
                                                       <td>18 / 20</td>
                                                       <td><span class="badge bg-success">Completed</span></td>
                                                   </tr>
                                               </tbody>
                                           </table>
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
</body>