package com.net.DAO;

import java.sql.*;
import com.net.bean.*;

public class TrainerDAO {
	
	static String dclass= "com.mysql.cj.jdbc.Driver";
	static String url="jdbc:mysql://localhost:3306/egym";
	static String username= "root";
	static String password= "";
	static Connection con = null;
	static int status=0;
	static Statement st= null;
	static PreparedStatement ps = null;
	static ResultSet rs=null;
	
	
public static int Login(UserBean ub) {
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int status = 0;
    
    try {
        Class.forName(dclass);
        con = DriverManager.getConnection(url, username, password);
        String sql = "SELECT name FROM members WHERE email = ? AND password = ?";
        ps = con.prepareStatement(sql);
        ps.setString(1, ub.getEmail());
        ps.setString(2, ub.getPassword());
        rs = ps.executeQuery();

        if (rs.next()) {
            ub.setName(rs.getString("name"));
            status = 1;
        }
        
    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
        status = -1; // Indicate error
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    return status;
}
public static int Register(UserBean ub) {
		
		try {
		
			Class.forName(dclass);
			con= DriverManager.getConnection(url,username,password);
			
			//for prepared statement 
			String sql ="insert into members (name,email,phone,dob,gender,password,role) values(?,?,?,?,?,?,?)";
			ps = con.prepareStatement(sql);
			ps.setString(1, ub.getName());
			ps.setString(2, ub.getEmail());
			ps.setString(3, ub.getPhone());
			ps.setString(4, ub.getDob()); 
			ps.setString(5, ub.getGender());
			ps.setString(6, ub.getPassword());
			ps.setString(7, "trainer");
			status = ps.executeUpdate();
		}
		
		
		catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return status;
			
	}


public static UserBean getUserDetailsByName(String userName) {
    UserBean user = null; // Initialize UserBean to null
    try {
        Class.forName(dclass);
        con = DriverManager.getConnection(url, username, password);
        String sql = "SELECT * FROM members WHERE name = ?"; // Change to email if needed
        ps = con.prepareStatement(sql);
        ps.setString(1, userName);
        rs = ps.executeQuery();
        // Check if a result is returned
        if (rs.next()) {
            // Create a new UserBean and populate it with data from the result set
            user = new UserBean();
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setPhone(rs.getString("phone"));
            user.setDob(rs.getString("dob"));
            user.setGender(rs.getString("gender"));
            user.setPassword(rs.getString("password"));
            // Set other fields as necessary
        }
    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
    }
	return user;
}
public static ResultSet Show() {
	
	try {
        
        Class.forName(dclass);
        con = DriverManager.getConnection(url, username, password);
        String sql = "SELECT * FROM members";
        ps =con.prepareStatement(sql);
        
        rs= ps.executeQuery();

	}
	
	catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	return rs;
}


	public static ResultSet ShowUpdate(String email) {
	    try {
	        Class.forName(dclass);
	        con = DriverManager.getConnection(url, username, password);
	        String sql = "SELECT * FROM members where email = ?";
	        ps = con.prepareStatement(sql);
	        ps.setString(1, email);
	        rs = ps.executeQuery();
	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace(); 
	    }
	    return rs;
	}


    public static int updateUser(UserBean ub) {
        try {
            Class.forName(dclass);
            con = DriverManager.getConnection(url, username, password);
            
            String sql = "UPDATE members SET name=?, phone=?, dob=?, gender=? WHERE email=?";
            ps = con.prepareStatement(sql);
            ps.setString(1, ub.getName());
            ps.setString(2, ub.getPhone());
            ps.setString(3, ub.getDob());
            ps.setString(4, ub.getGender());
            ps.setString(5, ub.getEmail());
            
            status = ps.executeUpdate();
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return status;
    }
    public static int updatePassword(String email, String newPassword) {
        try {
            Class.forName(dclass);
            con = DriverManager.getConnection(url, username, password);
            
            String sql = "UPDATE members SET password=? WHERE email=?";
            ps = con.prepareStatement(sql);
            ps.setString(1, newPassword);
            ps.setString(2, email);
            
            status = ps.executeUpdate();
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return status;
    }
    public static int deleteUser(String email, String userPassword) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            // Load driver and establish connection
            Class.forName(dclass);
            con = DriverManager.getConnection(url, username, password);
            
            // Debug: Log the deletion attempt
            System.out.println("Attempting to delete user with email: " + email);
            
            // First verify the password is correct
            String verifySql = "SELECT email FROM members WHERE email = ? AND password = ?";
            ps = con.prepareStatement(verifySql);
            ps.setString(1, email);
            ps.setString(2, userPassword);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                // Password is correct, proceed with deletion
                System.out.println("Password verified, proceeding with deletion");
                
                // Close the previous PreparedStatement and ResultSet
                rs.close();
                ps.close();
                
                // Now delete the user
                String deleteSql = "DELETE FROM members WHERE email = ?";
                ps = con.prepareStatement(deleteSql);
                ps.setString(1, email);
                
                int result = ps.executeUpdate();
                System.out.println("Deletion result: " + result + " rows affected");
                
                return result; // Return the number of rows affected
            } else {
                System.out.println("Password verification failed for email: " + email);
                return 0; // Password incorrect
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("Database driver not found: " + e.getMessage());
            e.printStackTrace();
            return -1;
        } catch (SQLException e) {
            System.err.println("SQL Error during user deletion: " + e.getMessage());
            e.printStackTrace();
            return -1;
        } finally {
            // Clean up resources in reverse order
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                System.err.println("Error closing resources: " + e.getMessage());
                e.printStackTrace();
            }
        }
    }
    
    // Alternative deleteUser method with clearer debugging
    public static int deleteUserWithDebug(String email, String userPassword) {
        Connection con = null;
        PreparedStatement psVerify = null;
        PreparedStatement psDelete = null;
        ResultSet rs = null;
        
        try {
            Class.forName(dclass);
            con = DriverManager.getConnection(url, username, password);
            con.setAutoCommit(false); // Start transaction
            
            System.out.println("=== DELETE USER DEBUG ===");
            System.out.println("Email: " + email);
            System.out.println("Password provided: " + (userPassword != null && !userPassword.isEmpty()));
            
            // Step 1: Check if user exists
            String checkUserSql = "SELECT email, password FROM members WHERE email = ?";
            psVerify = con.prepareStatement(checkUserSql);
            psVerify.setString(1, email);
            rs = psVerify.executeQuery();
            
            if (!rs.next()) {
                System.out.println("User not found with email: " + email);
                con.rollback();
                return 0;
            }
            
            String dbPassword = rs.getString("password");
            System.out.println("User found in database");
            System.out.println("Password match: " + userPassword.equals(dbPassword));
            
            // Step 2: Verify password
            if (!userPassword.equals(dbPassword)) {
                System.out.println("Password verification failed");
                con.rollback();
                return 0;
            }
            
            // Step 3: Delete user
            rs.close();
            psVerify.close();
            
            String deleteSql = "DELETE FROM members WHERE email = ?";
            psDelete = con.prepareStatement(deleteSql);
            psDelete.setString(1, email);
            
            int rowsAffected = psDelete.executeUpdate();
            System.out.println("Rows deleted: " + rowsAffected);
            
            if (rowsAffected > 0) {
                con.commit();
                System.out.println("User deletion committed successfully");
                return rowsAffected;
            } else {
                con.rollback();
                System.out.println("No rows were deleted - rolling back");
                return 0;
            }
            
        } catch (Exception e) {
            System.err.println("Error during user deletion: " + e.getMessage());
            e.printStackTrace();
            try {
                if (con != null) con.rollback();
            } catch (SQLException rollbackEx) {
                System.err.println("Error during rollback: " + rollbackEx.getMessage());
            }
            return -1;
        } finally {
            try {
                if (rs != null) rs.close();
                if (psVerify != null) psVerify.close();
                if (psDelete != null) psDelete.close();
                if (con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch (SQLException e) {
                System.err.println("Error closing resources: " + e.getMessage());
            }
        }
    }
    }