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
@WebServlet(urlPatterns = {"/student_profile"})
public class student_profile extends HttpServlet {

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
            out.println("<title>Servlet student_profile</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet student_profile at " + request.getContextPath() + "</h1>");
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
        int user_id=Integer.parseInt(request.getParameter("user_id"));
        String contact=request.getParameter("contact");
        String dob=request.getParameter("dob");
        String gender=request.getParameter("gender");
        String address_line=request.getParameter("address_line");
        String city=request.getParameter("city");
        String taluka=request.getParameter("taluka");
        String district=request.getParameter("district");
        String state=request.getParameter("state");
        String pincode=request.getParameter("pincode");
        PrintWriter pw=response.getWriter();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql="update student_profile set  dob=?, gender=?, address_line=?, city=?, taluka=?, district=?, state=?, pincode=? where user_id=?  ";
            PreparedStatement prt=con.prepareStatement(sql);
            prt.setString(1, dob);
            prt.setString(2, gender);
            prt.setString(3, address_line);
            prt.setString(4, city);
            prt.setString(5, taluka);
            prt.setString(6, district);
            prt.setString(7, state);
            prt.setString(8, pincode);
            prt.setInt(9, user_id);
            int row=prt.executeUpdate();
            if(row>0){
                pw.println("<script>");
                pw.println("alert('profile updated successfully')");
                pw.println("window.location='./student_dashboard/profile.jsp'");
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
