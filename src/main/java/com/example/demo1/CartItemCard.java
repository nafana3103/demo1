package com.example.demo1;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.Spinner;
import javafx.scene.control.SpinnerValueFactory;

public class CartItemCard {

    @FXML private Label nameLabel;
    @FXML private Label sizeLabel;
    @FXML private Label priceLabel;
    @FXML private Spinner<Integer> quantitySpinner;

    private CartItem item;
    private CartView cartView;

    public void setData(CartItem item, CartView cartView) {
        this.item = item;
        this.cartView = cartView;

        nameLabel.setText(item.getShoes().getManufacturer() + " | " + item.getShoes().getName_product());
        sizeLabel.setText("Размер: " + item.getStockItem().toString());
        updatePriceText();

        SpinnerValueFactory<Integer> factory =
                new SpinnerValueFactory.IntegerSpinnerValueFactory(
                        1,
                        item.getStockItem().getCount(),
                        item.getQuantity()
                );
        quantitySpinner.setValueFactory(factory);

        quantitySpinner.valueProperty().addListener((obs, oldVal, newVal) -> {
            if (newVal != null) {
                item.setQuantity(newVal);
                updatePriceText();
                cartView.updateTotal();
            }
        });
    }

    private void updatePriceText() {
        priceLabel.setText(String.format("%.2f x %d = %.2f руб.",
                item.getPrice(), item.getQuantity(), item.getTotal()));
    }

    @FXML
    private void handleRemove() {
        Cart.items.remove(item);
        cartView.refreshCart();
    }
}