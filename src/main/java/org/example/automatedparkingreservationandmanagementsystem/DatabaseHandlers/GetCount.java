package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class GetCount {
    public static int getCount(String tableName) {
        try (Connection conn = Database.getConnection()) {
            String query = "SELECT COUNT(*) FROM "+tableName;
            PreparedStatement pst = (PreparedStatement) conn.prepareStatement(query);
            ResultSet rst = pst.executeQuery();

            if(rst.next()) {
                return rst.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error getting from :"+tableName+"\nErrorCode : "+e.getMessage());
        }
        return 0;
    }
}
