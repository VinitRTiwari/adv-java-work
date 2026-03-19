/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package LoginModule;
import java.sql.*;
/**
 *
 * @author vinit
 */
public class DB {
    Connection conn;
    public DB(){
        try{
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/testingprac","root","root");        
        }catch(Exception ex){
            System.out.print("connection error....");
        }
    }
    public boolean checkConnection(String username,String password){
        try {
            String sql= "select username, password from javasql;";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                String user = rs.getString("username");
                String pass = rs.getString("password");
                if(username.equals(user) && password.equals(pass)){
                    return true;
                }
            }
            
            return false;
        } catch (SQLException ex) {
            System.getLogger(DB.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return false;
    }
    public String checkUser(String mail){
        String result = "no data found";
        try {
            
            String sql= "select username, password from javasql where email= ? ;";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, mail);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                String user = rs.getString("username");
                String pass = rs.getString("password");
                result = "username : "+ user + " " + "password : " + pass;
            }
            
            return result;
        } catch (SQLException ex) {
            System.getLogger(DB.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return result;
    }
    public int insertRecord(String user,String pass,String mail){
        try{
        String sql= "insert into javasql(username,password,email) values(?,?,?);";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.setString(3, mail);
            int out = ps.executeUpdate();
            return out;
        }
        catch(Exception ex){}
        return 0;
    }
}
