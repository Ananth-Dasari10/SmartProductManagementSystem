package login.com;

import java.io.Serializable;

public class ProductBean implements Serializable{	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private String code,name;
	private double price;
	private int stock;
	public ProductBean() {
		super();
	}
	public ProductBean(String code, String name, double price, int stock) {
		super();
		this.code = code;
		this.name = name;
		this.price = price;
		this.stock = stock;
	}
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public int getStock() {
		return stock;
	}
	public void setStock(int stock) {
		this.stock = stock;
	}
	@Override
	public String toString() {
		return "ProductBean [code=" + code + ", name=" + name + ", price=" + price + ", stock=" + stock + "]";
	}
	
	
}
