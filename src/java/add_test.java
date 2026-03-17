/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 *
 * @author Amruta05
 */
@WebServlet(urlPatterns = {"/add_test"})
public class add_test extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet add_test</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet add_test at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int c_id=Integer.parseInt(request.getParameter("course_id"));
        int t_id=Integer.parseInt(request.getParameter("t_id"));
        String topic=request.getParameter("topic");
        String exam_type=request.getParameter("exam_type");
        String date=request.getParameter("test_date");
        int duration=Integer.parseInt(request.getParameter("duration"));
        int q_count=Integer.parseInt(request.getParameter("duration"));
        int total_marks=Integer.parseInt(request.getParameter("duration"));
        String[] questions=request.getParameterValues("question[]");
        String[] optionA=request.getParameterValues("optionA[]");
        String[] optionB=request.getParameterValues("optionB[]");
        String[] optionC=request.getParameterValues("optionC[]");
        String[] optionD=request.getParameterValues("optionD[]");
        String[] answer=request.getParameterValues("correctAnswer[]");
        PrintWriter pw=response.getWriter();
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql="insert into test(course_id, topic, duration, total_marks, exam_type,date, q_count, teacher_id) values(?,?,?,?,?,?,?,?)";
            PreparedStatement prt=con.prepareStatement(sql,Statement.RETURN_GENERATED_KEYS);
            prt.setInt(1, c_id);
            prt.setString(2, topic);
            prt.setInt(3, duration);
            prt.setInt(4, total_marks);
            prt.setString(5, exam_type);
            prt.setString(6, date);
            prt.setInt(7, q_count);
            prt.setInt(8, t_id);
            int row=prt.executeUpdate();
            ResultSet rs = prt.getGeneratedKeys();
            int test_id = 0;

            if(rs.next()){
                test_id = rs.getInt(1);
            }
            String sql2="insert into questions(test_id, question, option1, option2, option3, option4, answer) values(?,?,?,?,?,?,?)";
            PreparedStatement prt2=con.prepareStatement(sql2);
            for(int i=0; i<questions.length; i++){
                prt2.setInt(1, test_id);
                prt2.setString(2, questions[i]);
                prt2.setString(3, optionA[i]);
                prt2.setString(4, optionB[i]);
                prt2.setString(5, optionC[i]);
                prt2.setString(6, optionD[i]);
                prt2.setString(7, answer[i]);
                prt2.executeUpdate();   
            }
            if(row>0){
            pw.println("<script>");
            pw.println("alert('test added successfully')");
            pw.println("window.location='teacher_dashboard/course_detail.jsp'");
            pw.println("</script>");
            }
        } catch (Exception e) {
            pw.println(e.getMessage());
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
