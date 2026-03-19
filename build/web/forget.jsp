<%-- 
    Document   : forget
    Created on : 18 Mar 2026, 9:13:31 pm
    Author     : vinit
--%><%@page import="LoginModule.DB"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>data</title>
    </head>
    <body>
        <% 
            String mail= request.getParameter("email");
            DB db = new DB();
            String rs = db.checkUser(mail);
            out.println(rs);
         %>
         <br>
         <a href="index.html">Go To Home Login....</a>
    </body>
</html>
