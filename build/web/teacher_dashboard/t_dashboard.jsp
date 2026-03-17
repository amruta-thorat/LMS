<%-- 
    Document   : t_dashboard
    Created on : 8 Jan 2026, 8:16:12 am
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="td_header.jsp" %>
<%@page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    String name = (String) session.getAttribute("username");
    if (name == null) {
        response.sendRedirect("./login_page.jsp");
        return;
    }
%>
<body>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db", "root", "");
            String sql = "select * from users where email=?";
            PreparedStatement prt = con.prepareStatement(sql);
            prt.setString(1, name);
            ResultSet rst = prt.executeQuery();
            while (rst.next()) {
                String tname = rst.getString("name");
                int user_id = rst.getInt("user_id");
                String email = rst.getString("email");
                String contact = rst.getString("contact");
                String role = rst.getString("role");
                String date_joined = rst.getString("date_joined");
                String password = rst.getString("password");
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
            <div class=" row td-header p-1 pb-1">
                <div class="col-4">
                    <a class="navbar-brand pb-3" href="index.html">
                        <i class="navbar-brand-icon bi-book "></i>
                        <span class="text-dark">LMS</span>
                    </a>
                </div>
                <div class="col-8">
                    <div class="row ">
                        <div class="col-10">
                            <div class="search-container  d-flex gap-2 align-items-end justify-content-end">
                                <input type="text" placeholder="Search students, courses..." class="border border-dark rounded form-control" />
                                <button class="custom-btn px-2 py-2 btn-dark"> <i class="bi bi-search"></i></button>
                            </div>
                        </div>
                        <div class="col-2">
                            <div class="d-flex gap-2">
                                <a class="fs-4 text-dark"><i class="bi bi-bell-fill"></i></a>
                                <a class="fs-4 text-dark"><i class="bi bi-chat-dots-fill"></i></a>
                                <a class="fs-4 text-dark"><i class="bi bi-calendar-event"></i></a>
                            </div>
                        </div> 
                    </div>
                </div>
            </div>

            <div class="td-body">
                <div class="row p-2 pt-3 h-100">
                    <div class="col-lg-6 px-5 h-auto">
                        <div class="td-custom-card rounded shadow p-4">
                            <div class="d-flex justify-content-between">
                                <b class="text-dark">See students progress</b>
                                <a class="custom-btn py-1 px-3" href="student_progress.jsp">see all</a>
                            </div>

                            <%
                                try {

                                    String studentSql
                                            = "SELECT u.user_id,u.name,e.course_id "
                                            + "FROM enrollment e "
                                            + "JOIN users u ON u.user_id=e.student_id "
                                            + "JOIN course c ON c.id=e.course_id "
                                            + "WHERE c.teacher_id=? LIMIT 5";

                                    PreparedStatement st = con.prepareStatement(studentSql);
                                    st.setInt(1, user_id);

                                    ResultSet studentRs = st.executeQuery();

                                    while (studentRs.next()) {

                                        int sid = studentRs.getInt("user_id");
                                        String sname = studentRs.getString("name");
                                        int courseId = studentRs.getInt("course_id");

                                        /* ----- TOTAL TUTORIALS FROM JSON ----- */
                                        int totalTutorials = 0;

                                        String filePath = application.getRealPath("/") + "tutorials.json";
                                        org.json.simple.parser.JSONParser parser = new org.json.simple.parser.JSONParser();
                                        org.json.simple.JSONArray tutorialList
                                                = (org.json.simple.JSONArray) parser.parse(new java.io.FileReader(filePath));

                                        for (Object obj : tutorialList) {

                                            org.json.simple.JSONObject tut = (org.json.simple.JSONObject) obj;

                                            Object courseObj = tut.get("course_id");

                                            if (courseObj != null) {

                                                int jsonCourseId = Integer.parseInt(courseObj.toString());

                                                if (jsonCourseId == courseId) {
                                                    totalTutorials++;
                                                }

                                            }

                                        }

                                        /* ----- COMPLETED TUTORIALS ----- */
                                        PreparedStatement p2 = con.prepareStatement(
                                                "SELECT COUNT(*) FROM tutorial_progress WHERE student_id=? AND course_id=?");

                                        p2.setInt(1, sid);
                                        p2.setInt(2, courseId);

                                        ResultSet pr = p2.executeQuery();

                                        int completed = 0;

                                        if (pr.next()) {
                                            completed = pr.getInt(1);
                                        }

                                        /* ----- PROGRESS ----- */
                                        int progress = 0;

                                        if (totalTutorials > 0) {
                                            progress = (completed * 100) / totalTutorials;
                                        }
                            %>

                            <div class="row py-1 border rounded mt-3">

                                <div class="col-3">
                                    <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg"
                                         class="img-fluid avatar-image"/>
                                </div>

                                <div class="col-7 d-flex flex-column justify-content-center">

                                    <p class="pb-0"><%=sname%></p>

                                    <div class="progress-bar border rounded border-dark pt-0">

                                        <div class="progress"
                                             style="background-color: var(--primary-color); width:<%=progress%>%">
                                        </div>

                                    </div>

                                </div>

                                <div class="col-2 d-flex align-items-center">
                                    <span><%=progress%>%</span>
                                </div>

                            </div>

                            <%
                                    }

                                } catch (Exception ex) {
                                    out.println(ex.getMessage());
                                }
                            %>



                        </div>

                    </div>

                    <div class="col-lg-6 px-5 h-auto d-flex justify-content-between flex-column " >
                        <div class="td-custom-card rounded shadow px-5 py-5 ">
                            <b class="text-dark ">Have more knowledge to share ?</b>
                            <div class="text-center pt-0 mt-4">
                                <button type="button"
                                        class="custom-btn rounded w-100 d-flex justify-content-center align-items-center py-2"
                                        data-bs-toggle="modal"
                                        data-bs-target="#create-course">

                                    <i class="bi bi-plus fs-3 me-2"></i>
                                    <span>Add new course...</span>
                                </button>
                            </div>

                        </div>
                        <div class="container">
                            <div class="modal fade" id="create-course" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="create-course" aria-hidden="true">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header" style="background-color: var(--primary-color)">
                                            <h6 class="modal-title fw-4 text-white">Create a new course</h6>
                                            <button type="button" class="btn-close text-white" data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body">
                                            <form class="form" method="post" action="<%= request.getContextPath()%>/course" enctype="multipart/form-data">
                                                <input type="hidden" name="teacher_id" value="<%=user_id%>">
                                                <div class="mb-3">
                                                    <label class="form-label">Course Title</label>
                                                    <input type="text" class="form-control" placeholder="Enter course title" name="title" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Short Description</label>
                                                    <textarea class="form-control" rows="2" placeholder="Brief course description" name="text" required></textarea>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Course Type</label>
                                                    <select class="form-select" id="courseType" name="course_type" required>
                                                        <option  selected disabled >Select</option>
                                                        <option value="free">Free</option>
                                                        <option value="paid">Paid</option>
                                                    </select>
                                                </div>
                                                <div class="mb-3 d-none" id="priceField">
                                                    <label class="form-label">Course Price (₹)</label>
                                                    <input type="number" class="form-control" placeholder="Enter amount" name="price">
                                                </div>

                                                <div class="mb-3">
                                                    <label class="form-label">Course Category</label>
                                                    <select class="form-select" name="category" required>
                                                        <option selected disabled>Select category</option>
                                                        <option value="math">Mathematics</option>
                                                        <option value="reasoning">Reasoning</option>
                                                        <option value="programming">Programming</option>
                                                        <option value="data_structure">Data Structures</option>
                                                        <option value="Aptitude">Aptitude</option>
                                                    </select>
                                                </div>

                                                <div class="mb-3">
                                                    <label class="form-label">Course Image</label>
                                                    <input type="file" class="form-control" accept="image/*" enctype="multipart/form-data" name="img">
                                                </div>
                                                <div class="text-end">
                                                    <button type="submit" class="custom-btn" >save</button>
                                                </div>
                                            </form>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>




                        <%
                            List<String> courseNames = new ArrayList<>();
                            List<Integer> studentCounts = new ArrayList<>();

                            try {

                                String query = "SELECT c.name, COUNT(e.student_id) AS total_students "
                                        + "FROM course c LEFT JOIN enrollment e ON c.id = e.course_id "
                                        + "GROUP BY c.id";

                                PreparedStatement ps = con.prepareStatement(query);
                                ResultSet rs = ps.executeQuery();

                                while (rs.next()) {
                                    courseNames.add(rs.getString("name"));
                                    studentCounts.add(rs.getInt("total_students"));
                                }

                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        %>

                        <div class=" py-4 h-auto">
                            <div class="card shadow border p-2 h-auto ">
                                <b class="text-center">Course performance Graph</b>
                                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                                <canvas id="courseChart" width="400" height="200"></canvas>

                                <script>

                                    var courseNames = [
                                    <%
                                    for (int i = 0; i < courseNames.size(); i++) {
                                    %>
                                        "<%=courseNames.get(i)%>",
                                    <%
                                    }
                                    %>
                                    ];

                                    var studentCounts = [
                                    <%
                                    for (int i = 0; i < studentCounts.size(); i++) {
                                    %>
                                    <%=studentCounts.get(i)%>,
                                    <%
                                    }
                                    %>
                                    ];

                                    const ctx = document.getElementById('courseChart');

                                    new Chart(ctx, {
                                        type: 'bar',
                                        data: {
                                            labels: courseNames,
                                            datasets: [{
                                                    label: 'Students Enrolled',
                                                    data: studentCounts,
                                                    backgroundColor: 'rgba(231, 111, 81, 1)'
                                                }]
                                        },
                                        options: {
                                            scales: {
                                                y: {
                                                    beginAtZero: true
                                                }
                                            }
                                        }
                                    });

                                </script>


                            </div>
                        </div>

                    </div>
                </div>
            </div>
            <%
                    }
                } catch (Exception e) {
                    PrintWriter pw = response.getWriter();
                    pw.println(e.getMessage());
                }
            %>
            <script>
                var coursetype = document.getElementById('courseType');
                var pricefield = document.getElementById('priceField');
                coursetype.addEventListener('change', function () {
                    if (this.value == 'paid') {
                        pricefield.classList.remove('d-none');
                    } else {
                        pricefield.classList.add('d-none');
                    }

                });
            </script>
            </body>