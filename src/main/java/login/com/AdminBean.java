package login.com;

public class AdminBean {
	private String fname,email,password,confirmPassword;
	private long phno;
	public AdminBean() {
		super();
	}
	public AdminBean(String fname, String email, String password, String confirmPassword, long phno) {
		super();
		this.fname = fname;
		this.email = email;
		this.password = password;
		this.confirmPassword = confirmPassword;
		this.phno = phno;
	}
	public String getFname() {
		return fname;
	}
	public void setFname(String fname) {
		this.fname = fname;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getConfirmPassword() {
		return confirmPassword;
	}
	public void setConfirmPassword(String confirmPassword) {
		this.confirmPassword = confirmPassword;
	}
	public long getPhno() {
		return phno;
	}
	public void setPhno(long phno) {
		this.phno = phno;
	}
	
}
