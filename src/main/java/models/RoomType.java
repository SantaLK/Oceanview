package models;

public class RoomType {
    private int typeId;
    private String typeName;
    private double pricePerNight;
    private int maxOccupancy;
    private String description;

    public RoomType() {}

    public RoomType(int typeId, String typeName, double pricePerNight, int maxOccupancy, String description) {
        this.typeId = typeId;
        this.typeName = typeName;
        this.pricePerNight = pricePerNight;
        this.maxOccupancy = maxOccupancy;
        this.description = description;
    }

    public int getTypeId() { return typeId; }
    public void setTypeId(int typeId) { this.typeId = typeId; }

    public String getTypeName() { return typeName; }
    public void setTypeName(String typeName) { this.typeName = typeName; }

    public double getPricePerNight() { return pricePerNight; }
    public void setPricePerNight(double pricePerNight) { this.pricePerNight = pricePerNight; }

    public int getMaxOccupancy() { return maxOccupancy; }
    public void setMaxOccupancy(int maxOccupancy) { this.maxOccupancy = maxOccupancy; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
