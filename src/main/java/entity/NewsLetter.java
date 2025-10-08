package entity;

public class NewsLetter {
	String email;
	boolean enable;
	
	public NewsLetter() {
		// TODO Auto-generated constructor stub
	}

	public NewsLetter(String email, boolean enable) {
		super();
		this.email = email;
		this.enable = enable;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public boolean isEnable() {
		return enable;
	}

	public void setEnable(boolean enable) {
		this.enable = enable;
	}
	
	
}
