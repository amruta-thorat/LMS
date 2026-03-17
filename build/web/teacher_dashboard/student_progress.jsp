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
<b><%=ssname%></b>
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
    <% 
                                     }                           
                        } catch (Exception e) {
                        PrintWriter pw=response.getWriter();
                        pw.println(e.getMessage());
                        }
    %>
</body>