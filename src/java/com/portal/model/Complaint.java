package com.portal.model;

/**
 * Complaint.java
 * JavaBean that represents a single campus complaint record.
 */
public class Complaint {

    private int    id;
    private String studentName;
    private String department;
    private String issueType;
    private String description;
    private String status;

    // ---- Default constructor ----
    public Complaint() {}

    // ---- Parameterised constructor (without id – used for new complaints) ----
    public Complaint(String studentName, String department,
                     String issueType,  String description) {
        this.studentName = studentName;
        this.department  = department;
        this.issueType   = issueType;
        this.description = description;
        this.status      = "Pending";
    }

    // ---- Getters ----
    public int    getId()          { return id; }
    public String getStudentName() { return studentName; }
    public String getDepartment()  { return department; }
    public String getIssueType()   { return issueType; }
    public String getDescription() { return description; }
    public String getStatus()      { return status; }

    // ---- Setters ----
    public void setId(int id)                   { this.id = id; }
    public void setStudentName(String name)     { this.studentName = name; }
    public void setDepartment(String dept)      { this.department = dept; }
    public void setIssueType(String type)       { this.issueType = type; }
    public void setDescription(String desc)     { this.description = desc; }
    public void setStatus(String status)        { this.status = status; }
}
