package com.voting.model;
import java.time.LocalDateTime;

public class Candidate implements java.io.Serializable {
    private static final long serialVersionUID = 1L;
    private int id, userId, electionId, voteCount;
    private String party, description, status;
    private String userName, electionTitle;
    private LocalDateTime createdAt;

    public Candidate() {}

    public int getId()                         { return id; }
    public void setId(int v)                   { this.id = v; }
    public int getUserId()                     { return userId; }
    public void setUserId(int v)               { this.userId = v; }
    public int getElectionId()                 { return electionId; }
    public void setElectionId(int v)           { this.electionId = v; }
    public String getParty()                   { return party; }
    public void setParty(String v)             { this.party = v; }
    public String getDescription()             { return description; }
    public void setDescription(String v)       { this.description = v; }
    public String getStatus()                  { return status; }
    public void setStatus(String v)            { this.status = v; }
    public String getUserName()                { return userName; }
    public void setUserName(String v)          { this.userName = v; }
    public String getElectionTitle()           { return electionTitle; }
    public void setElectionTitle(String v)     { this.electionTitle = v; }
    public int getVoteCount()                  { return voteCount; }
    public void setVoteCount(int v)            { this.voteCount = v; }
    public LocalDateTime getCreatedAt()        { return createdAt; }
    public void setCreatedAt(LocalDateTime v)  { this.createdAt = v; }

    public boolean isPending()  { return "pending".equals(status); }
    public boolean isApproved() { return "approved".equals(status); }
}
