package com.voting.model;
import java.time.LocalDateTime;

public class User implements java.io.Serializable {
    private static final long serialVersionUID = 1L;
    private int id;
    private String name, email, password, role;
    private LocalDateTime createdAt;

    public User() {}
    public User(String name, String email, String password, String role) {
        this.name = name; this.email = email; this.password = password; this.role = role;
    }

    public int getId()                        { return id; }
    public void setId(int id)                 { this.id = id; }
    public String getName()                   { return name; }
    public void setName(String v)             { this.name = v; }
    public String getEmail()                  { return email; }
    public void setEmail(String v)            { this.email = v; }
    public String getPassword()               { return password; }
    public void setPassword(String v)         { this.password = v; }
    public String getRole()                   { return role; }
    public void setRole(String v)             { this.role = v; }
    public LocalDateTime getCreatedAt()       { return createdAt; }
    public void setCreatedAt(LocalDateTime v) { this.createdAt = v; }

    public boolean isAdmin()     { return "admin".equals(role); }
    public boolean isVoter()     { return "voter".equals(role); }
    public boolean isCandidate() { return "candidate".equals(role); }
}
