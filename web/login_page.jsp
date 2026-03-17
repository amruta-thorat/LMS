<%-- 
    Document   : login page
    Created on : 2 Jan 2026, 11:46:16 am
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<body>
    <section class="login-section  " >
        <div class="login-section-nav px-5 py-3 text-end">
            <a href="index.jsp"> <i class="bi bi-arrow-left-circle-fill fs-3"></i></a>
        </div>
        <form class="from login-form  p-lg-5 p-3  shadow rounded" method="post" action="login_servlet" >
            <h4 class="text-center p-2 pb-4"> sign in</h4>
            <div class="form-group mb-5 p-2 custom-form-group" >
                <input type="email" class="form-control px-5 " placeholder="User Name" name="email" >
                <span>
                    <i class="bi bi-person login-icon" ></i>
                </span>
            </div> 
            <div class="form-group mb-5 p-2 custom-form-group">
                <input type="password" class="form-control px-5" placeholder="Password" name="password" >
                <span>
                    <i class="bi bi-lock-fill login-icon"></i>
                </span>
            </div> 
            <div class="form-group row mb-5 pt-3">
                <div class="col-lg-6 col-12">
                    <input type="checkbox" class="form-check-input" name="remember-me"> <span class="ps-2">remember me</span>
                </div>
                <div class="col-lg-6 col-12 text-end">
                    <a class="nav-link text-primary" href="#">forget password?</a>
                </div>
            </div>
            <button class="btn custom-btn w-100">sign in</button>
            <p class="pt-3 text-center text-dark">don't have an account? <a class="fw-bold" href="register.jsp">register now!</a></p>
        </form>
    </section>
</body>
