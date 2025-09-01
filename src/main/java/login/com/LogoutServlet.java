package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		HttpSession hs=req.getSession(false);
		if(hs==null) {
			req.setAttribute("msg", "session invalidate....");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			hs.removeAttribute("alist");
			hs.removeAttribute("bean");
			req.getRequestDispatcher("logout.jsp").forward(req, res);
		}
	}
}
