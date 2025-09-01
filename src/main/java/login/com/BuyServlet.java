package login.com;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
@WebServlet("/buyProductServlet")
public class BuyServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		HttpSession hs=req.getSession(false);
		if(hs==null) {
			req.setAttribute("msg", "invalid code....");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			ProductBean pb=new ProductBean();
			String code=req.getParameter("pcode");
			pb=new BuyDao().get(code);
			if(pb!=null) {

				hs.setAttribute("pbean", pb);
				req.getRequestDispatcher("buy.jsp").forward(req, res);
			}
		}
		
	}
}
