package com.voting.model;
import java.time.LocalDateTime;

public class Election implements java.io.Serializable {
    private static final long serialVersionUID = 1L;
    private int id;
    private String title, description, status;
    private LocalDateTime startDate, endDate, createdAt;

    public Election() {}

    public int getId()                          { return id; }
    public void setId(int v)                    { this.id = v; }
    public String getTitle()                    { return title; }
    public void setTitle(String v)              { this.title = v; }
    public String getDescription()              { return description; }
    public void setDescription(String v)        { this.description = v; }
    public String getStatus()                   { return status; }
    public void setStatus(String v)             { this.status = v; }
    public LocalDateTime getStartDate()         { return startDate; }
    public void setStartDate(LocalDateTime v)   { this.startDate = v; }
    public LocalDateTime getEndDate()           { return endDate; }
    public void setEndDate(LocalDateTime v)     { this.endDate = v; }
    public LocalDateTime getCreatedAt()         { return createdAt; }
    public void setCreatedAt(LocalDateTime v)   { this.createdAt = v; }

    public boolean isActive()    { return "Active".equals(status); }
    public boolean isUpcoming()  { return "Upcoming".equals(status); }
    public boolean isCompleted() { return "Completed".equals(status); }
}
