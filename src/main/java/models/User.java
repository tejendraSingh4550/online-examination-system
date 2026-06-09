package models;

public class User {

    private int id;
    private String name;
    private String email;
    private String password;
    private String role;

    // GET ID

    public int getId() {

        return id;
    }

    public void setId(int id) {

        this.id = id;
    }

    // GET NAME

    public String getName() {

        return name;
    }

    public void setName(String name) {

        this.name = name;
    }

    // GET EMAIL

    public String getEmail() {

        return email;
    }

    public void setEmail(String email) {

        this.email = email;
    }

    // GET PASSWORD

    public String getPassword() {

        return password;
    }

    public void setPassword(String password) {

        this.password = password;
    }

    // GET ROLE

    public String getRole() {

        return role;
    }

    public void setRole(String role) {

        this.role = role;
    }
}