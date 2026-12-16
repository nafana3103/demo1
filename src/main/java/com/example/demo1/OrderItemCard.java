package com.example.demo1;

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.Label;
import javafx.scene.layout.AnchorPane;
import javafx.stage.Stage;
import java.io.IOException;

public class OrderItemCard {

    @FXML private AnchorPane rootPane;
    @FXML private Label nameLabel;
    @FXML private Label sizeLabel;
    @FXML private Label qtyLabel;
    @FXML private Label priceLabel;

    private OrderItem item;
    private OrderSum order;

    public void setData(OrderItem item, OrderSum order) {
        this.item = item;
        this.order = order;

        nameLabel.setText(item.getName());
        sizeLabel.setText("Размер: " + item.getSize());
        qtyLabel.setText("Кол-во: " + item.getQuantity());
        priceLabel.setText(String.format("%.2f руб.", item.getPrice()));

        rootPane.setOnMouseClicked(event -> {
            if (event.getClickCount() == 2) {
                openOrderDetail();
            }
        });
    }

    private void openOrderDetail() {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("OrderDetail.fxml"));
            Parent root = loader.load();

            OrderDetail controller = loader.getController();
            OrderSummary summary = new OrderSummary(
                    order.getId_order(),
                    order.getNum_order(),
                    order.getData_order(),
                    order.getClientName()
            );
            controller.initData(summary, item);

            Stage stage = new Stage();
            stage.setScene(new Scene(root));
            stage.setTitle("Детали позиции заказа №" + order.getNum_order());
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}