package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class test {
	public static void main(String[] args) {
		String driver = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
		String url = "jdbc:sqlserver://localhost:1433;databaseName=ASM_Java3News;encrypt=false;trustServerCertificate=true";
		String user = "sa";
		String pass = "1903";
		
		try {
            // Nạp driver
            Class.forName(driver);
            System.out.println("✅ Nạp driver thành công!");

            // Kết nối CSDL
            Connection conn = DriverManager.getConnection(url, user, pass);
            System.out.println("✅ Kết nối thành công tới CSDL!");

            // Đóng kết nối
            conn.close();
            System.out.println("✅ Đã đóng kết nối.");

        } catch (Exception e) {
            System.out.println("❌ Kết nối thất bại!");
            e.printStackTrace();
        }
		
	}
}
