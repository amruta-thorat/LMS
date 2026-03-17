
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import com.mysql.cj.Session;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.*;

/**
 *
 * @author Amruta05
 */
@WebServlet(urlPatterns = {"/login_servlet"})
public class login_servlet extends HttpServlet {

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
            out.println("<title>Servlet login_servlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet login_servlet at " + request.getContextPath() + "</h1>");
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
       
        String femail=request.getParameter("email");
        PrintWriter pw=response.getWriter();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql = "SELECT user_id, email, role FROM users WHERE email=? AND role='student' AND isApprove='true'";
            PreparedStatement prt=con.prepareStatement(sql);
            prt.setString(1,femail );
            ResultSet rst=prt.executeQuery();
            if(rst.next()){
                HttpSession session=request.getSession();
                session.setAttribute("username", femail);
                session.setAttribute("student_id", rst.getInt("user_id"));
                response.sendRedirect("student_dashboard/student_dashboard.jsp");
            }
            else{
            String sql2="select user_id, email, role from users where email=? AND role='teacher' AND isApprove='true'";
            PreparedStatement prt2=con.prepareStatement(sql2);
            prt2.setString(1, femail);
            ResultSet rst2=prt2.executeQuery();
            if(rst2.next()){
                HttpSession session=request.getSession();
                session.setAttribute("username", femail);
                session.setAttribute("student_id", rst2.getInt("user_id"));
                response.sendRedirect("teacher_dashboard/t_dashboard.jsp");
            }
            else{
                String sql3="select user_id, email, role from users where email=? AND role='admin' AND isApprove='true'";
                PreparedStatement prt3=con.prepareStatement(sql3);
                prt3.setString(1, femail);
                ResultSet rst3=prt3.executeQuery();
                if(rst3.next()){
                    HttpSession session=request.getSession();
                    session.setAttribute("username", femail);
                    session.setAttribute("student_id", rst3.getInt("user_id"));
                    response.sendRedirect("admin_dashboard/admin.jsp");
                }
            }
            }
        } catch (Exception e) {
         pw.println(e.getMessage())   ;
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
