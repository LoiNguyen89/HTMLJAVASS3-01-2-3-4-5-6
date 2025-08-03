package com.example.seassion03bai1;

public class Student {
    private static int idAuto = 1; 

    private int id;
    private String name;
    private int age;
    private String address;

    public Student() {
        this.id = idAuto++;
    }

    public Student(String name, int age, String address) {
        this.id = idAuto++;
        this.name = name;
        this.age = age;
        this.address = address;
    }



    



    public int getId() {
        return id;
    }


    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
}
