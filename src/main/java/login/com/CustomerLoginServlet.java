package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/customerlogin")
public class CustomerLoginServlet extends HttpServlet{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		String uname=req.getParameter("uname");
		String password=req.getParameter("password");
		CustomerBean cb=new CustomerLoginDao().select(uname, password);
		if(cb==null) {
			req.setAttribute("msg", "Customer Not Available...");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			HttpSession hs=req.getSession();
			hs.setAttribute("bean", cb);
			req.getRequestDispatcher("customerLogin.jsp").forward(req, res);
		}
	}
}
