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
@WebServlet(urlPatterns = {"/admin_profile_security"})
public class admin_profile_security extends HttpServlet {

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
            out.println("<title>Servlet admin_profile_security</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet admin_profile_security at " + request.getContextPath() + "</h1>");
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
        String current_pass=request.getParameter("current_password");
        String new_pass=request.getParameter("new_password");
        String confirm_pass=request.getParameter("confirm_password");
        String user_id=(String)request.getParameter("user_id");
        PrintWriter pw=response.getWriter();
        
        if(!confirm_pass.equals(new_pass)){
            pw.println("<script>alert('new passwords do not match')</script>");
        }
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql="select * from users where password=? and user_id=?";
            PreparedStatement prt=con.prepareStatement(sql);
            prt.setString(1, current_pass);
            prt.setString(2, user_id);
           ResultSet rst=prt.executeQuery();
           if(rst.next()){
               String sql2="update users set password=? where user_id=?";
               PreparedStatement prt2=con.prepareStatement(sql2);
               prt2.setString(1, new_pass);
               prt2.setString(2, user_id);
               int row=prt2.executeUpdate();
               if(row>0){
                pw.println("<script>");
                pw.println("alert(' password updated successfully')");
                pw.println("window.location='./admin_dashboard/profile.jsp'");
                pw.println("</script>");
               }
           }
            else{
                pw.println("<script>");
                pw.println("alert(' please enter the correct password')");
                pw.println("window.location='./admin_dashboard/profile.jsp'");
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
