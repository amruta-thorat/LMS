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
@WebServlet(urlPatterns = {"/user_approval"})
public class user_approval extends HttpServlet {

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
            out.println("<title>Servlet user_approval</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet user_approval at " + request.getContextPath() + "</h1>");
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
       
       String uname=request.getParameter("name");
       String role=request.getParameter("role");
       PrintWriter pw=response.getWriter();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql="update users set role=?, isApprove=? where email=?";
            PreparedStatement prt=con.prepareStatement(sql);
            prt.setString(1, role);
            prt.setString(2, "true");
            prt.setString(3, uname);
            int row=prt.executeUpdate();
            if(row>0){
                if("admin".equals(role)){
                    String sql2="select user_id from users where email=?";
                    PreparedStatement prt2=con.prepareStatement(sql2);
                    prt2.setString(1, uname);
                    ResultSet rst=prt2.executeQuery();
                    while(rst.next()){
                         int user_id=rst.getInt(1);
                         String sql3="insert into admin_profile(user_id)values(?)";
                         PreparedStatement prt3=con.prepareStatement(sql3);
                         prt3.setInt(1, user_id);
                         int row2=prt3.executeUpdate();
                         if(row2>0){
                             pw.println("<script>");
                             pw.println("alert('update successfully') ");
                             pw.println("window.location='./admin_dashboard/notification.jsp'");
                             
                         
                         }
                    }
                    
                }
                else if("student".equals(role)){
                    String sql2="select user_id from users where email=?";
                    PreparedStatement prt2=con.prepareStatement(sql2);
                    prt2.setString(1, uname);
                    ResultSet rst=prt2.executeQuery();
                    while(rst.next()){
                         int user_id=rst.getInt(1);
                         String sql3="insert into student_profile(user_id)values(?)";
                         PreparedStatement prt3=con.prepareStatement(sql3);
                         prt3.setInt(1, user_id);
                         int row2=prt3.executeUpdate();
                         if(row2>0){
                             pw.println("<script>");
                             pw.println("alert('update successfully') ");
                             pw.println("window.location='./admin_dashboard/notification.jsp'");
                         }
                    }
                         
                         }
                else{
                    String sql4="select user_id from users where email=?";
                    PreparedStatement prt4=con.prepareStatement(sql4);
                    prt4.setString(1, uname);
                    ResultSet rst4=prt4.executeQuery();
                    while(rst4.next()){
                         int user_id=rst4.getInt(1);
                         String sql5="insert into teacher_profile(user_id)values(?)";
                         PreparedStatement prt5=con.prepareStatement(sql5);
                         prt5.setInt(1, user_id);
                         int row3=prt5.executeUpdate();
                         if(row3>0){
                             pw.println("<script>");
                             pw.println("alert('update successfully') ");
                             pw.println("window.location='./admin_dashboard/notification.jsp'");
                         }
                    }
                         
                
                }
                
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
