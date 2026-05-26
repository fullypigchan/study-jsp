package com.app.ex;

import java.io.IOException;
import java.net.URLEncoder;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Ex03Result extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//String fruitName = req.getParameter("fruitName");
//String fruitPrice = req.getParameter("fruitPrice");
//
//req.getRequestDispatcher("/ex03-result.jsp?fruitName="+ URLEncoder.encode(fruitName,"UTF-8") + "&fruitPrice=" + fruitPrice).forward(req, resp);
// 이미 URL의 쿼리스트링으로 파라미터가 넘어왔으므로
// forward할 때 다시 붙일 필요 없음
req.getRequestDispatcher("/ex03-result.jsp").forward(req, resp);
}
}
