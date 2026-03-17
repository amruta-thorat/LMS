<%-- 
    Document   : register
    Created on : 5 Jan 2026, 6:37:48 pm
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<body class="" style="background-color: rgba(0,0,0,0.8)">
    <div class="h-100 px-5 row p-3 m-5 ">
        <div class="col-lg-6 col-12 px-5 py-3 shadow mt-2 bg-white rounded" style="border: 1px solid var(--primary-color)">
            <div class="d-flex justify-content-between">
                <a class="navbar-brand pb-5" href="index.html">
                        <i class="navbar-brand-icon bi-book me-2"></i>
                        <span class="text-dark">LMS</span>
                </a>
                <a href="index.jsp"> <i class="bi bi-arrow-left-circle-fill fs-3 text-dark"></i></a>
            </div>
            <h5>create Your account</h5>
            <p>fill the form below to crate an account</p>
            <form class="from pt-5" method="post" action="register_servlet">
                <div class="from-group pb-3">
                    <label class="form-label">Full Name*</label>
                    <input type="text" name="name" class="form-control " placeholder="eg. john stanvik" required>
                </div>
                <div class="row pb-3">
                    <div class="form-group col-lg-6 col-12 py-2">
                        <label class="form-label">Email id*</label>
                        <input type="email" name="email" class="form-control " placeholder="eg. xyz12@gmail.com" required>
                    </div>
                    <div class="form-group col-lg-6 col-12 py-2">
                        <label class="form-label">Contact*</label>
                        <input type="number" name="contact" class="form-control " placeholder="eg. 9896547896" required>
                    </div>
                </div>
                <div class="row pb-3">
                    <div class="form-group col-lg-6 col-12 py-2">
                        <label class="form-label">password*</label>
                        <input type="password" name="password" class="form-control " id="password1" required>
                    </div>
                    <div class="form-group col-lg-6 col-12 py-2">
                        <label class="form-label">password confirmation*</label>
                        <input type="password" name="password-confirm" class="form-control " id="password2" required>
                    </div>
                </div>
                <div class="from-group d-flex gap-2 pb-4">
                    <input type="checkbox" class="form-check" required>
                    <span>i have accepted all the terms and condition</span>
                </div>
                <div class="text-end">
                    <input type="submit" class="btn custom-btn" value="sign up">
                </div>
            </form>
        </div>
        <div class="col-lg-6 col-12 pt-2 p-0 ">
            <img src="images/58683.jpg" class="img-fluid text-center" alt="alt"/>
        </div>
    </div>
    
</body>
