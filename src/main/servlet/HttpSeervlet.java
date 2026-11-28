package com.servlet;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;

public class HttpSeervlet extends HttpServlet {

    public void doGet(HttpServletRequest req,
                     HttpServletResponse res)
                     throws ServletException, IOException {

        res.setContentType("text/html");

        PrintWriter pw = res.getWriter();

        pw.println("<html><body>");
        pw.println("Welcome to servlet");
        pw.println("</body></html>");

        pw.close();
    }
}