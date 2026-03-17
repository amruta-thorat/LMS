<%-- 
    Document   : logout
    Created on : 11 Jan 2026, 10:04:09 pm
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
session.invalidate();
response.sendRedirect("index.jsp");
%>