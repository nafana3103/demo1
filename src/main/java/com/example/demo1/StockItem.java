package com.example.demo1;

public class StockItem {
    private int id_stock_items;
    private String size_name;
    private int count;

    public StockItem(int id_stock_items, String size_name, int count) {
        this.id_stock_items = id_stock_items;
        this.size_name = size_name;
        this.count = count;
    }

    public int getId_stock_items() { return id_stock_items; }
    public int getCount() { return count; }

    @Override
    public String toString() {
        return size_name;
    }
}