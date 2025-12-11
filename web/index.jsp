<%-- 
    Document   : index
    Created on : Dec 11, 2025, 9:45:57 PM
    Author     : davin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- index.jsp: mengarahkan ke Home melalui redirect sederhana --%>
<%
response.sendRedirect(request.getContextPath() + "/home");
%>
•