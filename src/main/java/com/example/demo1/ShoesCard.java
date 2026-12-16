package com.example.demo1;

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.AnchorPane;
import javafx.stage.Stage;

import java.io.File;
import java.io.IOException;

public class ShoesCard {

    @FXML private Label categoryLabel;
    @FXML private Label compositionLabel;
    @FXML private Label countLabel;
    @FXML private ImageView imageCard;
    @FXML private Label manufNameLabel;
    @FXML private Label priceLabel;
    @FXML private AnchorPane rootPane;

    private Shoes currentShoes;

    public void setShoesCardData(Shoes shoes){
        this.currentShoes = shoes;

        manufNameLabel.setText(shoes.getManufacturer() + " | " + shoes.getName_product());
        categoryLabel.setText("Категория: " + shoes.getCategory());
        compositionLabel.setText("Состав: " + shoes.getComposition());

        String quantityText = (shoes.getCount() > 5) ? "много" : "мало";
        countLabel.setText("Количество: " + quantityText);

        double finalPrice;
        if (shoes.isHasRecentOrders()) {
            finalPrice = shoes.getPrice();
        } else {
            finalPrice = shoes.getPrice() * 0.75;
        }
        priceLabel.setText(String.format("%.2f руб.", finalPrice));

        String path = shoes.image;
        if(path != null && !path.isEmpty()){
            File file = new File(path);
            Image image = new Image(file.toURI().toString());
            imageCard.setImage(image);
        }else {
            imageCard.setImage(null);
        }

        rootPane.setOnMouseClicked(event -> {
            if (event.getClickCount() == 2) {
                String role = ShoesList.currentUser.getRole();
                if (ShoesList.currentUser != null &&
                        ("Авторизованный пользователь".equals(role) || "Менеджер".equals(role) || "Администратор".equals(role))) {
                    openOrderCard();
                } else {
                    showAlert("Доступ запрещен", "Гости не могут оформлять заказы.");
                }
            }
        });
    }

    private void openOrderCard() {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("OrderCard.fxml"));
            Parent root = loader.load();

            OrderCard controller = loader.getController();
            controller.initData(currentShoes, ShoesList.currentUser);

            Stage stage = new Stage();
            stage.setScene(new Scene(root));
            stage.setTitle("Оформление заказа");
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void showAlert(String title, String message) {
        Alert alert = new Alert(Alert.AlertType.WARNING);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}