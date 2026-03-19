<%-- 
    Document   : User Page
    Created on : 18 Mar 2026, 7:46:38 pm
    Author     : vinit
--%>
<%@page import="LoginModule.DB"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>user</title>
    </head>
    <body>
        <% 
            String username = request.getParameter("username");
            String password= request.getParameter("pass");
            DB db = new DB();
            boolean rs = db.checkConnection(username,password);
            if(!rs){
                RequestDispatcher rd = request.getRequestDispatcher("index.html");
                rd.forward(request, response);
            }
         %>
         <h1>Hello <% out.println(username); %>!</h1>
    </body>
</html>
