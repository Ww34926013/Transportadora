package com.transporte.gerente;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletContextAttributeEvent;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/oi")
public class OiServletPrincipal  extends HttpServlet{
	@Override
	protected void service(HttpServletRequest arg0, HttpServletResponse arg1) throws IOException {
		
		PrintWriter out = arg1.getWriter();
		out.println("<html>");
		out.println("<body>");
		out.println("vamos testa o servlet");
		out.println("</body>");
		out.println("</html>");
		// TODO Auto-generated method stub
		
	}

}
