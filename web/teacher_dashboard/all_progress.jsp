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
    int user_id=(Integer)session.getAttribute("id");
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
                <body>

<div class="container py-4">

<h4 class="mb-4">All Students Progress</h4>

<%
try{

String studentSql =
"SELECT u.user_id,u.name,e.course_id,c.name AS course_name " +
"FROM enrollment e " +
"JOIN users u ON u.user_id=e.student_id " +
"JOIN course c ON c.id=e.course_id " +
"WHERE c.teacher_id=?";

PreparedStatement st = con.prepareStatement(studentSql);
st.setInt(1,user_id);

ResultSet studentRs = st.executeQuery();

while(studentRs.next()){

int sid = studentRs.getInt("user_id");
String ssname = studentRs.getString("name");
String courseName = studentRs.getString("course_name");
int courseId = studentRs.getInt("course_id");


/* ---------- TOTAL TUTORIALS FROM JSON ---------- */

int totalTutorials = 0;

String filePath = application.getRealPath("/") + "tutorials.json";
org.json.simple.parser.JSONParser parser = new org.json.simple.parser.JSONParser();
org.json.simple.JSONArray tutorialList =
(org.json.simple.JSONArray) parser.parse(new java.io.FileReader(filePath));

for(Object obj : tutorialList){

org.json.simple.JSONObject tut = (org.json.simple.JSONObject)obj;

Object courseObj = tut.get("course_id");

if(courseObj!=null){

int jsonCourseId = Integer.parseInt(courseObj.toString());

if(jsonCourseId == courseId){
totalTutorials++;
}

}

}


/* ---------- COMPLETED TUTORIALS ---------- */

PreparedStatement p2 = con.prepareStatement(
"SELECT COUNT(*) FROM tutorial_progress WHERE student_id=? AND course_id=?");

p2.setInt(1,sid);
p2.setInt(2,courseId);

ResultSet pr = p2.executeQuery();

int completed = 0;

if(pr.next()){
completed = pr.getInt(1);
}


/* ---------- PROGRESS ---------- */

int progress = 0;

if(totalTutorials>0){
progress = (completed*100)/totalTutorials;
}

%>

<div class="row py-2 border rounded mt-3 align-items-center">

<div class="col-lg-2 text-center">
<img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg"
class="img-fluid avatar-image"/>
</div>

<div class="col-lg-4">
<b><%=sname%></b>
<p class="text-muted mb-0 small"><%=courseName%></p>
</div>

<div class="col-lg-4">

<div class="progress-bar border rounded border-dark">

<div class="progress"
style="background-color: var(--primary-color); width:<%=progress%>%;">
</div>

</div>

</div>

<div class="col-lg-2 text-center">
<b><%=progress%>%</b>
</div>

</div>

<%
}

}catch(Exception ex){
out.println(ex.getMessage());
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
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
