/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.sql.*;

/**
 *
 * @author Amruta05
 */
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 10,  // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
@WebServlet(urlPatterns = {"/course"})
public class course extends HttpServlet {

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
            out.println("<title>Servlet course</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet course at " + request.getContextPath() + "</h1>");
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
        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();
        int tid=Integer.parseInt(request.getParameter("teacher_id"));
        String name = request.getParameter("title");
        String des = request.getParameter("text");
        String courseType = request.getParameter("course_type");

        int price = 0; 

        if ("paid".equalsIgnoreCase(courseType)) {
            String priceStr = request.getParameter("price");

            if (priceStr != null && !priceStr.trim().isEmpty()) {
                price = Integer.parseInt(priceStr);
            }
        }


        String category = request.getParameter("category");

        // Get image correctly
        Part imgPart = request.getPart("img");
        String fileName = imgPart.getSubmittedFileName();

        // Upload path
        String uploadPath = "C://Users//Amruta05//Documents//NetBeansProjects//learning_mgmt//web//images//uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        // Save image
        String imagePath = "uploads" + File.separator + fileName;
        imgPart.write(uploadPath + File.separator + fileName);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/lms_db", "root", "");

            String sql = "INSERT INTO course(name, description, course_type, prize, category, image, teacher_id) VALUES (?,?,?,?,?,?,?)";
            PreparedStatement prt = con.prepareStatement(sql);

            prt.setString(1, name);
            prt.setString(2, des);
            prt.setString(3, courseType);
            prt.setInt(4, price);
            prt.setString(5, category);
            prt.setString(6, imagePath); // ✅ store path, not file object
            prt.setInt(7,tid);

            int row = prt.executeUpdate();
            if (row > 0) {
                pw.println("Data inserted successfully");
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
