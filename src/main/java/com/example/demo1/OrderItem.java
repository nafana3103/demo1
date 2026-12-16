package com.example.demo1;

public class OrderItem {
    private int id_order_items;
    private int id_stock_items;
    private String name;
    private String size;
    private int quantity;
    private double price;

    public OrderItem(int id_order_items, int id_stock_items, String name, String size, int quantity, double price) {
        this.id_order_items = id_order_items;
        this.id_stock_items = id_stock_items;
        this.name = name;
        this.size = size;
        this.quantity = quantity;
        this.price = price;
    }

    public int getId_order_items() { return id_order_items; }
    public int getId_stock_items() { return id_stock_items; }
    public int getQuantity() { return quantity; }
    public double getPrice() { return price; }
    public String getName() { return name; }
    public String getSize() { return size; }

    @Override
    public String toString() {
        return String.format("%s | Размер: %s | Кол-во: %d шт. | Цена: %.2f руб. (Сумма: %.2f)",
                name, size, quantity, price, (price * quantity));
    }
}