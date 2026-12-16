package com.example.demo1;

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.layout.AnchorPane;
import javafx.stage.Modality;
import javafx.stage.Stage;

public class OrderCardItem {

    @FXML private AnchorPane rootPane;
    @FXML private Label orderIdLabel;
    @FXML private Label dateLabel;
    @FXML private Label clientLabel;

    private OrderSum order;
    private Runnable onUpdated;

    public void setData(OrderSum order, Runnable onUpdated) {
        this.order = order;
        this.onUpdated = onUpdated;

        orderIdLabel.setText("Заказ №" + order.getNum_order());
        dateLabel.setText("Дата: " + order.getData_order());
        clientLabel.setText("Клиент: " + order.getClientName());

        rootPane.setOnMouseClicked(event -> {
            if (event.getClickCount() == 2) {
                openOrderItemsView();
            }
        });
    }

    private void openOrderItemsView() {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("OrderItemsView.fxml"));
            Parent root = loader.load();

            OrderItemsView controller = loader.getController();
            controller.initData(order);

            Stage stage = new Stage();
            stage.initModality(Modality.APPLICATION_MODAL);
            stage.setScene(new Scene(root));
            stage.setTitle("Состав заказа №" + order.getNum_order());
            stage.showAndWait();

            if (onUpdated != null) {
                onUpdated.run();
            }
        } catch (Exception e) {
            e.printStackTrace();
            Alert alert = new Alert(Alert.AlertType.ERROR);
            alert.setTitle("Ошибка");
            alert.setHeaderText(null);
            alert.setContentText("Не удалось открыть состав заказа: " + e.getMessage());
            alert.showAndWait();
        }
    }
}