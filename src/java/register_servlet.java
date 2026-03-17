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
@WebServlet(urlPatterns = {"/register_servlet"})
public class register_servlet extends HttpServlet {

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
            out.println("<title>Servlet register_servlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet register_servlet at " + request.getContextPath() + "</h1>");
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
        
        String name=request.getParameter("name");
        String contact=request.getParameter("contact");
        String email=request.getParameter("email");
        String password=request.getParameter("password");
        
        
        PrintWriter pw=response.getWriter();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
            String sql="insert into users(name,contact, email, password)values(?,?,?,?)";
            PreparedStatement prt=con.prepareStatement(sql);
            prt.setString(1,name);
            prt.setString(2,contact);
            prt.setString(3,email);
            prt.setString(4,password);
            
            int row=prt.executeUpdate();
             
            if(row>0){
                ResultSet rst=prt.getGeneratedKeys();
                if(rst.next()){
                    int user_id=rst.getInt(1);
                    String sql2="insert into admin_profile(user_id)values(?)";
                    PreparedStatement prt2=con.prepareStatement(sql2);
                    prt2.setInt(1, user_id);
                    int row2=prt2.executeUpdate();
                    if(row2>0){
                    pw.println("<script>");
                    pw.println("alert('register successfully')");
                    pw.println("window.location='login_page.jsp'");
                    pw.println("</script>");
                    }
                    
                }
                
            }
            else{
            pw.println("something went wrong");
            }
        } catch (Exception e) {
            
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
