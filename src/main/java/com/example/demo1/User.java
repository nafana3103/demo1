package com.example.demo1;

public class User {
    int id_user;
    String last_name;
    String name;
    String patronymic;
    String role;

    public User(int id_user, String last_name, String name, String patronymic, String role) {
        this.id_user = id_user;
        this.last_name = last_name;
        this.name = name;
        this.patronymic = patronymic;
        this.role = role;
    }

    public int getId_user() { return id_user; }
    public String getLast_name() { return last_name; }
    public String getName() { return name; }
    public String getPatronymic() { return patronymic; }
    public String getRole() { return role; }

    @Override
    public String toString() {
        return last_name + " " + name + " " + patronymic;
    }
}