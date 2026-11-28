package com.vipul.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        PrintWriter out = response.getWriter();

        request.getRequestDispatcher("/link.html").include(request, response);

        Cookie ck[] = request.getCookies();

        String name = null;

        if (ck != null) {

            for (Cookie c : ck) {

                if (c.getName().equals("name")) {
                    name = c.getValue();
                    break;
                }
            }
        }

        if (name != null && !name.equals("")) {

            out.print("<b>Welcome to Profile</b>");
            out.print("<br>Welcome, " + name);

        } else {

            out.print("Please login first");

            request.getRequestDispatcher("/login.html").include(request, response);
        }

        out.close();
    }
}
