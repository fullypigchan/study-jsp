package com.app.ex;

import java.io.IOException;
import java.net.URLEncoder;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Ex04 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("ex04.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String region = req.getParameter("region");
        if(region.equals("경기도")) {
      	region = "남양주시";
        }else if(region.equals("서울")) {
      	region= "강남";
        }else {
      	region = "알 수 없음";
        }
     	System.out.println(region);
        resp.sendRedirect(req.getContextPath() + "/ex04-result?region=" + URLEncoder.encode(region, "UTF-8"));
    }
}