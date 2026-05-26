package com.app.ex;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



//실습1
//   정수 2개 입력(ex02.jsp) 후 덧셈 결과 출력(ex02-result.jsp)
public class Ex02  extends HttpServlet{
   @Override
   protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      req.getRequestDispatcher("/ex02.jsp").forward(req, resp);
   }
   
   @Override
   protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      int num1 = Integer.parseInt(req.getParameter("number1")); 
      int num2 = Integer.parseInt(req.getParameter("number2")); 
      int sum = num1 + num2;
      resp.sendRedirect(req.getContextPath() + "/ex02-result?sum=" + sum);
   }
}
