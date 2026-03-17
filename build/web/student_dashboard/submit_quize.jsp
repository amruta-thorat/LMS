<%-- 
    Document   : submit_quize
    Created on : 4 Mar 2026, 9:43:53 am
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
int tutorialId = Integer.parseInt(request.getParameter("tutorial_id"));
int courseId = Integer.parseInt(request.getParameter("course_id"));

Integer studentIdObj=(Integer) session.getAttribute("student_id");
if (studentIdObj == null){
    response.sendRedirect("../login_page.jsp");
    return;
    }
    int studentId=studentIdObj;

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/lms_db","root","");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM quiz WHERE tutorial_id=?");
ps.setInt(1,tutorialId);

ResultSet rs = ps.executeQuery();

int score = 0;

while(rs.next()){
    int quizId = rs.getInt("quiz_id");
    int correct = rs.getInt("correct_option");

    String answer = request.getParameter("q"+quizId);

    if(answer != null && Integer.parseInt(answer)==correct){
        score++;
    }
}
%>

<h3>Your Score: <%=score%></h3>

<%
/* Mark tutorial as completed */
PreparedStatement ps2 = con.prepareStatement(
"INSERT INTO tutorial_progress(student_id,course_id,tutorial_id,completed) VALUES(?,?,?,1)");

ps2.setInt(1,studentId);
ps2.setInt(2,courseId);
ps2.setInt(3,tutorialId);
ps2.executeUpdate();
%>

<a class="btn btn-primary"
   href="tutorial.jsp?course_id=<%=courseId%>&id=<%=tutorialId+1%>">
   Next Tutorial →
</a>