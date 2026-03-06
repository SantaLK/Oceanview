package daos;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Utils.DBConnection;
import models.RoomType;

public class RoomTypeDAO {

    public List<RoomType> getAllRoomTypes() {
        List<RoomType> roomTypes = new ArrayList<>();
        String sql = "SELECT * FROM room_types";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                RoomType type = new RoomType();
                type.setTypeId(rs.getInt("type_id"));
                type.setTypeName(rs.getString("type_name"));
                type.setPricePerNight(rs.getDouble("price_per_night"));
                type.setMaxOccupancy(rs.getInt("max_occupancy"));
                type.setDescription(rs.getString("description"));
                roomTypes.add(type);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return roomTypes;
    }

    public RoomType getRoomTypeById(int id) {
        String sql = "SELECT * FROM room_types WHERE type_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                RoomType type = new RoomType();
                type.setTypeId(rs.getInt("type_id"));
                type.setTypeName(rs.getString("type_name"));
                type.setPricePerNight(rs.getDouble("price_per_night"));
                type.setMaxOccupancy(rs.getInt("max_occupancy"));
                type.setDescription(rs.getString("description"));
                return type;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
