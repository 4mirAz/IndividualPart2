package com.model;
import java.io.Serializable;

public class ProfileBean implements Serializable {
    private String name;
    private String studentID;
    private String program;
    private String email;
    private String hobbies;
    private String introduction;
    private String photo;

    public ProfileBean() {}

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getStudentID() { return studentID; }
    public void setStudentID(String studentID) { this.studentID = studentID; }
    public String getProgram() { return program; }
    public void setProgram(String program) { this.program = program; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getHobbies() { return hobbies; }
    public void setHobbies(String hobbies) { this.hobbies = hobbies; }
    public String getIntroduction() { return introduction; }
    public void setIntroduction(String introduction) { this.introduction = introduction; }
    public String getPhoto() { return photo; }
    public void setPhoto(String photo) { this.photo = photo; }
}