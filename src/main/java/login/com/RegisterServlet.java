package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/register")
public class RegisterServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		AdminBean ab=new AdminBean();
		ab.setFname(req.getParameter("fname"));
		ab.setEmail(req.getParameter("email"));
		ab.setPhno(Long.parseLong(req.getParameter("phno")));
		ab.setPassword(req.getParameter("password"));
		ab.setConfirmPassword(req.getParameter("cpassword"));
		int k=new AdminDao().insert(ab);
		if(k>0) {
			req.setAttribute("msg", "Registration Success....");
			req.getRequestDispatcher("register1.jsp").forward(req, res);;
		}
		else
		{
			req.setAttribute("msg", "Registration Failed....");
			req.getRequestDispatcher("register2.jsp").forward(req, res);
		}
	}

}
