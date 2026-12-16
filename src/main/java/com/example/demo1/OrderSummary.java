package com.example.demo1;

public class OrderSummary {
    private int id_order;
    private String num_order;
    private String data_order;
    private String clientName;

    public OrderSummary(int id_order, String num_order, String data_order, String clientName) {
        this.id_order = id_order;
        this.num_order = num_order;
        this.data_order = data_order;
        this.clientName = clientName;
    }

    public int getId_order() { return id_order; }
    public String getNum_order() { return num_order; }
    public String getData_order() { return data_order; }
    public String getClientName() { return clientName; }
}