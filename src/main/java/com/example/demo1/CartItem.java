package com.example.demo1;

public class CartItem {
    private Shoes shoes;
    private StockItem stockItem;
    private int quantity;
    private double price;
    private User client;

    public CartItem(Shoes shoes, StockItem stockItem, int quantity, double price, User client) {
        this.shoes = shoes;
        this.stockItem = stockItem;
        this.quantity = quantity;
        this.price = price;
        this.client = client;
    }


    public Shoes getShoes() { return shoes; }
    public StockItem getStockItem() { return stockItem; }
    public int getQuantity() { return quantity; }
    public double getPrice() { return price; }
    public User getClient() { return client; }

    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getTotal() {
        return price * quantity;
    }

    public void setClient(User client) { this.client = client; }
}