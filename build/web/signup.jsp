<%-- 
    Document   : signup
    Created on : 19 Mar 2026, 6:59:58 am
    Author     : vinit
--%>
<%@page import="LoginModule.DB"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>sign up Page</title>
        <link href="main.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <form action="" method="post">
            <center>
            <div class="format-main"><!-- comment -->
                <h1>Registration Form</h1><!-- comment --><br><!-- comment -->
                <div id="div1">
                Username <input type="text" name="username" required><br><!-- comment -->
                </div>
                <div id="div2">
                Password <input type="password" name="pass" required><br><!-- comment -->
                </div>
                <div id="div4">
                Email <input type="email" name="email" required><br><!-- comment -->
                </div>
                <div id="div3">
                <input type="submit" name="register" value="Register">
                <input type="button" name="back" value="Already Register" onclick="window.location.href='index.html'">
                </div>
            </div></center>
            <%
               
              String user = request.getParameter("username");
              String pass = request.getParameter("pass");
              String mail = request.getParameter("email");
              if(user != null && pass != null && mail!= null){
                  DB db = new DB();
              int chk = db.insertRecord(user,pass,mail);
              if(chk == 0){
                  RequestDispatcher rd = request.getRequestDispatcher("signup.jsp");
                  rd.forward(request, response);
              }
              }
              
            %>
        </form>
    </body>
</html>
