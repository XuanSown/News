package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Iterator;

import jakarta.servlet.jsp.jstl.sql.Result;

public class Jdbc {
	static String driver = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
	static String url = "jdbc:sqlserver://localhost:1433;databaseName=ASM_Java3News;encrypt=false;trustServerCertificate=true";
	static String user = "sa";
	static String pass = "1903";
	
	
	public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName(driver);
            conn = DriverManager.getConnection(url, user, pass);
            System.out.println("Kết nối CSDL thành công!");
        } catch (Exception e) {
            System.out.println("Kết nối thất bại!");
            e.printStackTrace();
        }
        return conn;
    }
	
	public static PreparedStatement creaPreparedStatement(String sql, Object ...value) {
		Connection conn = getConnection();
		PreparedStatement statement = null;
		try {
			if (sql.startsWith("{")) {
				statement = conn.prepareCall(sql);
			} else {
				statement = conn.prepareStatement(sql);
			}
			for(int i = 0; i < value.length; i++) {
				statement.setObject(i+1, value[i]);
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
		return statement;
		
	}
	
	public static int executeUpdate(String sql, Object ...value) throws SQLException {
		PreparedStatement statement = creaPreparedStatement(sql, value);
		return statement.executeUpdate();
	}
	
	public static ResultSet executeQuery(String sql, Object ...value) throws SQLException {
		PreparedStatement statement = creaPreparedStatement(sql, value);
		return statement.executeQuery();
		
	}
	
}
