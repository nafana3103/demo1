package com.example.demo1;

public class Shoes {
    int id_product;
    String category;
    int count;
    String image;
    String name_product;
    String manufacturer;
    String description;
    String composition;
    double price;
    boolean hasRecentOrders;

    public Shoes(int id_product, String category, int count, String image, String name_product, String manufacturer,
                 String description, String composition, double price, boolean hasRecentOrders) {
        this.id_product = id_product;
        this.category = category;
        this.count = count;
        this.image = image;
        this.name_product = name_product;
        this.manufacturer = manufacturer;
        this.description = description;
        this.composition = composition;
        this.price = price;
        this.hasRecentOrders = hasRecentOrders;
    }

    public int getId_product() {
        return id_product;
    }

    public void setId_product(int id_product) {
        this.id_product = id_product;
    }


    public boolean isHasRecentOrders() {
        return hasRecentOrders;
    }

    public void setHasRecentOrders(boolean hasRecentOrders) {
        this.hasRecentOrders = hasRecentOrders;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public int getCount() {
        return count;
    }

    public void setCount(int count) {
        this.count = count;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public String getName_product() {
        return name_product;
    }

    public void setName_product(String name_product) {
        this.name_product = name_product;
    }

    public String getManufacturer() {
        return manufacturer;
    }

    public void setManufacturer(String manufacturer) {
        this.manufacturer = manufacturer;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getComposition() {
        return composition;
    }

    public void setComposition(String composition) {
        this.composition = composition;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }
}
