package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/custreg")
public class CustomerRegisterServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		
			CustomerBean cb=new CustomerBean();
			cb.setUserName(req.getParameter("uname"));
			cb.setPassword(req.getParameter("password"));
			cb.setFirstName(req.getParameter("fname"));
			cb.setLastName(req.getParameter("lname"));
			cb.setGmail(req.getParameter("mid"));
			cb.setPhno(Long.parseLong(req.getParameter("phno")));
			int k=new CustomerRegisterDao().insert(cb);
			if(k>0) {
				req.setAttribute("msg", "Customer Registered Successfulley...");
				req.getRequestDispatcher("customerRegister.jsp").forward(req, res);
			}
			else
			{
				req.setAttribute("msg", "Customer Registration fail...");
				req.getRequestDispatcher("msg.jsp").forward(req, res);
			}
		
		
	}
	
	
}
