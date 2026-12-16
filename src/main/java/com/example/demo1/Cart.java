package com.example.demo1;

import java.util.ArrayList;
import java.util.List;

public class Cart {
    public static List<CartItem> items = new ArrayList<>();

    public static double getTotalSum() {
        double sum = 0;
        for (CartItem item : items) {
            sum = sum + item.getTotal();
        }
        return sum;
    }

    public static void clear() {
        items.clear();
    }
}