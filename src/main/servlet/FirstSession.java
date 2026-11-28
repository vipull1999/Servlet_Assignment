package com.vipul.servlet;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class FirstServlet extends HttpServlet {

    public void doGet(HttpServletRequest request,
                      HttpServletResponse response)
                      throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String n = request.getParameter("userName");

        out.print("Welcome " + n);

        HttpSession session = request.getSession();

        session.setAttribute("uname", n);

        out.print("<a href='servlet2'>visit</a>");

        out.close();
    }
}
