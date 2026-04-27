package Staff;

import java.sql.Date;
import java.sql.Time;

public class Booking {
    private int bookingID;
    private int userID;
    private String roomID;
    private String eventName;
    private String ptjProgramme;
    private Date date;
    private Time startTime;
    private Time endTime;
    private String status;
    private String roomName;

    // Getters and setters
    public int getBookingID() { return bookingID; }
    public void setBookingID(int bookingID) { this.bookingID = bookingID; }
    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }
    public String getRoomID() { return roomID; }
    public void setRoomID(String roomID) { this.roomID = roomID; }
    public String getEventName() { return eventName; }
    public void setEventName(String eventName) { this.eventName = eventName; }
    public String getPtjProgramme() { return ptjProgramme; }
    public void setPtjProgramme(String ptjProgramme) { this.ptjProgramme = ptjProgramme; }
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
    public Time getStartTime() { return startTime; }
    public void setStartTime(Time startTime) { this.startTime = startTime; }
    public Time getEndTime() { return endTime; }
    public void setEndTime(Time endTime) { this.endTime = endTime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getRoomName() { return roomName; }
    public void setRoomName(String roomName) { this.roomName = roomName; }
}
