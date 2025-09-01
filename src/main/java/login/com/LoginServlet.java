package login.com;
import java.io.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LoginServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		String name=req.getParameter("aname");
		String password=req.getParameter("password");
		AdminBean ab=new LoginDao().retrive(name, password);
		if(ab!=null) {
			HttpSession hs=req.getSession();
			hs.setAttribute("bean", ab);
			req.getRequestDispatcher("loginsuccess.jsp").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "login failed.....");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
	}
}
