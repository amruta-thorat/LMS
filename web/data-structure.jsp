<%-- 
    Document   : data-structure
    Created on : 9 Jan 2026, 8:55:14 pm
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
    </body>
</html>
<%-- 
    Document   : courses
    Created on : 1 Jan 2026, 2:23:08 pm
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<%@page import="java.sql.*" %>
<div class="container-fluid courses-header" >
    <div class="container">
        <div class="row p-3">
            <div class="col-lg-2 ">
                <a class="navbar-brand">
                        <i class="navbar-brand-icon bi-book me-2"></i>
                        <span >LMS</span>
                </a>
            </div>
            <div class="col-lg-9 d-flex justify-content-center ">
                <ul class="nav ">
                    <li class="nav-item"><a class="nav-link text-white link link--kale" href="courses.jsp">languages</a></li>
                    <li class="nav-item"><a class="nav-link text-white link link--kale" href="aptitude.jsp">Aptitude</a></li>
                    <li class="nav-item"><a class="nav-link text-white link link--kale" href="math.jsp">Math</a></li>
                    <li class="nav-item"><a class="nav-link text-white link link--kale" href="math.jsp">data structure</a></li>
                </ul>
            </div>
            <div class="col-lg-1 text-3">
                <a class="nav-link" href="index.jsp"><i class="bi bi-arrow-left fs-3 text-white "></i></a>
            </div>
        </div>
    </div>
</div>
<section class="course-section">
    <div class="row">
        <div class="col-lg-2 h-auto section-padding text-center bg-light">
            <ul class="navbar nav flex-column">
                <li class="nav-item"><a class="custom-link ">Home</a></li>
                <hr>
                <li class="nav-item"><a class="custom-link ">courses</a></li>
                <hr>
                <li class="nav-item"><a class="custom-link ">register</a></li>
                <hr>
            </ul>
        </div>
         <div class="col-lg-10 h-100 p-4">
            <div class="course-search container pt-3">
                <div class="row pb-3 p-3">
                    <div class="col-lg-8 col-8 search-box" >
                        <input type="text" class="search-bar w-lg-50 w-100" id="course-search" placeholder="search here" style="position:absolute; padding:10px 40px; border-radius: 10px">
                        <i class="bi bi-search"></i>
                    </div>
                    <div class="col-lg-4 col-4 text-end">
                        <select name="course-type" class="btn btn-outline-dark " >
                            <option value="show_all" class="p-3" selected>show all</option>
                            <option value="free" class="p-3">free</option>
                            <option value="paid" class="p-3">paid</option>
                        </select>
                    </div>
                </div>
            </div>
                
                    
        <%
          PrintWriter pw = response.getWriter();
          try {
                  Class.forName("com.mysql.cj.jdbc.Driver");
                  Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                  String sql="select * from course where category='data_structure'";
                  PreparedStatement prt=con.prepareStatement(sql);
                  ResultSet rst=prt.executeQuery();
                  int counter=0;
                  %>
                  <div class="row pt-3">
                  <%
                  
                  while(rst.next()){
                  String title=rst.getString("name");
                  String des=rst.getString("description");
                  String course_type=rst.getString("course_type");
                  int prize=rst.getInt("prize");
                  String img=rst.getString("image");
                  counter++;
                  %>
            
            
                
                    
                    <div class="col-lg-4 col-12 p-4">
                        <div class="course-custom-card h-100 p-2 border shadow rounded d-flex flex-column justify-content-between">
                            <div class="course-image text-center p-0">
                                <img src="images/<%= img %>" alt="alt" class="img-fluid img-thumbnail" width="100%"/>
                            </div>
                            <div class="course-text pt-2 px-2">
                                <h6 class="title-text" style="color: var(--primary-color)"><%= title %></h6>
                                <p><%= des %></p>
                            </div>
                            <div class="course-footer px-2">
                                <div class="row">
                                    <div class="col-lg-8 col-8">
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-fill"></i>
                                        <i class="bi bi-star-half"></i>
                                        <i class="bi bi-star"></i>
                                    </div>
                                    <div class="col-lg-4 col-4">
                                        <% 
                                        if(prize==0){                                           
                                          %>  
                                          <span class="fw-bolder">Free</span>
                                    <%
                                    }
                                    else{
                                           %>
                                            <span>₹ <%= prize %></span>
                                           <%  
                                           }
                                               %>

                                    </div>
                                </div>
                                <div class="text-center p-3">
                                    <a class="custom-btn" href="login_page.jsp">start now!</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% 
if(counter==3){
%>
 </div>
                       <% 
                        }
                        %>
                   <%
                }
              } catch (Exception e) {
                pw.println(e.getMessage());
              }
  
            %>
            
            
                       
            </div>
        </div>
    
    
</section>
