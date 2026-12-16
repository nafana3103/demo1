package com.example.demo1;

import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.stage.Stage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderDetail {

    @FXML private TextField orderIdField;
    @FXML private TextField dateField;
    @FXML private TextField clientField;
    @FXML private TextField productField;
    @FXML private ComboBox<StockItem> sizeComboBox;
    @FXML private Spinner<Integer> qtySpinner;
    @FXML private TextField priceField;

    @FXML private Button deleteBtn;
    @FXML private Button saveBtn;

    private DBHandler dbHandler = new DBHandler();
    private OrderSummary currentOrder;
    private OrderItem currentItem;
    private int idProduct;
    private double unitPrice = 0.0;

    public void initData(OrderSummary order, OrderItem item) {
        this.currentOrder = order;
        this.currentItem = item;
        this.unitPrice = item.getPrice();

        orderIdField.setText(String.valueOf(order.getNum_order()));
        dateField.setText(order.getData_order());
        clientField.setText(order.getClientName());
        productField.setText(item.getName());

        orderIdField.setEditable(false);
        dateField.setEditable(false);
        clientField.setEditable(false);
        productField.setEditable(false);
        priceField.setEditable(false);

        SpinnerValueFactory<Integer> qtyFactory =
                new SpinnerValueFactory.IntegerSpinnerValueFactory(1, 9999, item.getQuantity());
        qtySpinner.setValueFactory(qtyFactory);

        qtySpinner.valueProperty().addListener((obs, oldValue, newValue) -> {
            if (newValue != null) {
                priceField.setText(String.format("%.2f руб.", unitPrice * newValue));
            }
        });
        priceField.setText(String.format("%.2f руб.", unitPrice * item.getQuantity()));

        loadIdProductAndSizes();
        setupPermissions();
    }

    private void setupPermissions() {
        String role = ShoesList.currentUser.getRole();

        if ("Администратор".equals(role)) {
            deleteBtn.setVisible(true);
            saveBtn.setVisible(true);
            sizeComboBox.setDisable(false);
            qtySpinner.setDisable(false);
        } else if ("Менеджер".equals(role)) {
            deleteBtn.setVisible(true);
            saveBtn.setVisible(false);
            sizeComboBox.setDisable(true);
            qtySpinner.setDisable(true);
        } else {
            deleteBtn.setVisible(false);
            saveBtn.setVisible(false);
            sizeComboBox.setDisable(true);
            qtySpinner.setDisable(true);
        }
    }

    private void loadIdProductAndSizes() {
        String getProductIdSql = "SELECT id_product FROM stock_items WHERE id_stock_items = ?";
        try (Connection conn = dbHandler.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(getProductIdSql)) {
            pstmt.setInt(1, currentItem.getId_stock_items());
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                idProduct = rs.getInt("id_product");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        String sql = "SELECT si.id_stock_items, s.sizes, si.count " +
                "FROM stock_items si " +
                "JOIN sizes s ON si.id_sizes = s.id_sizes " +
                "WHERE si.id_product = ?";

        try (Connection conn = dbHandler.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, idProduct);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                StockItem stock = new StockItem(
                        rs.getInt("id_stock_items"),
                        rs.getString("sizes"),
                        rs.getInt("count")
                );
                sizeComboBox.getItems().add(stock);

                if (stock.getId_stock_items() == currentItem.getId_stock_items()) {
                    sizeComboBox.setValue(stock);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @FXML
    private void handleSaveChanges() {
        StockItem newSize = sizeComboBox.getValue();
        if (newSize == null) {
            showAlert(Alert.AlertType.WARNING, "Ошибка", "Выберите размер.");
            return;
        }

        int newQty = qtySpinner.getValue();
        int oldStockId = currentItem.getId_stock_items();
        int newStockId = newSize.getId_stock_items();
        int oldQty = currentItem.getQuantity();

        try (Connection conn = dbHandler.getConnection()) {
            conn.setAutoCommit(false);

            if (oldStockId != newStockId) {
                String checkStock = "SELECT count FROM stock_items WHERE id_stock_items = ?";
                try (PreparedStatement psCheck = conn.prepareStatement(checkStock)) {
                    psCheck.setInt(1, newStockId);
                    ResultSet rs = psCheck.executeQuery();
                    if (rs.next() && rs.getInt("count") < newQty) {
                        showAlert(Alert.AlertType.ERROR, "Ошибка", "На складе недостаточно выбранного размера!");
                        return;
                    }
                }
            } else {
                if (newQty > oldQty) {
                    String checkStock = "SELECT count FROM stock_items WHERE id_stock_items = ?";
                    try (PreparedStatement psCheck = conn.prepareStatement(checkStock)) {
                        psCheck.setInt(1, newStockId);
                        ResultSet rs = psCheck.executeQuery();
                        if (rs.next() && rs.getInt("count") < (newQty - oldQty)) {
                            showAlert(Alert.AlertType.ERROR, "Ошибка", "На складе недостаточно товара!");
                            return;
                        }
                    }
                }
            }

            String updOrderItem = "UPDATE order_items SET id_stock_items = ?, count = ? WHERE id_order_items = ?";
            try (PreparedStatement ps1 = conn.prepareStatement(updOrderItem)) {
                ps1.setInt(1, newStockId);
                ps1.setInt(2, newQty);
                ps1.setInt(3, currentItem.getId_order_items());
                ps1.executeUpdate();
            }

            String returnOldStock = "UPDATE stock_items SET count = count + ? WHERE id_stock_items = ?";
            try (PreparedStatement ps2 = conn.prepareStatement(returnOldStock)) {
                ps2.setInt(1, oldQty);
                ps2.setInt(2, oldStockId);
                ps2.executeUpdate();
            }

            String takeNewStock = "UPDATE stock_items SET count = count - ? WHERE id_stock_items = ?";
            try (PreparedStatement ps3 = conn.prepareStatement(takeNewStock)) {
                ps3.setInt(1, newQty);
                ps3.setInt(2, newStockId);
                ps3.executeUpdate();
            }

            conn.commit();
            showAlert(Alert.AlertType.INFORMATION, "Успех", "Изменения успешно сохранены!");
            handleBack();

        } catch (SQLException e) {
            e.printStackTrace();
            showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось сохранить изменения: " + e.getMessage());
        }
    }

    @FXML
    private void handleDeleteOrder() {
        Alert confirm = new Alert(Alert.AlertType.CONFIRMATION);
        confirm.setTitle("Удаление заказа");
        confirm.setHeaderText("Вы уверены?");
        confirm.setContentText("Удалить заказ №" + currentOrder.getNum_order() + "? Остатки вернутся на склад.");

        if (confirm.showAndWait().get() == ButtonType.OK) {
            try (Connection conn = dbHandler.getConnection()) {
                conn.setAutoCommit(false);

                String returnAllStock = "UPDATE stock_items si SET count = si.count + oi.count " +
                        "FROM order_items oi WHERE si.id_stock_items = oi.id_stock_items AND oi.id_order = ?";
                try (PreparedStatement ps1 = conn.prepareStatement(returnAllStock)) {
                    ps1.setInt(1, currentOrder.getId_order());
                    ps1.executeUpdate();
                }

                try (PreparedStatement ps2 = conn.prepareStatement("DELETE FROM order_items WHERE id_order = ?")) {
                    ps2.setInt(1, currentOrder.getId_order());
                    ps2.executeUpdate();
                }

                try (PreparedStatement ps3 = conn.prepareStatement("DELETE FROM orders WHERE id_orders = ?")) {
                    ps3.setInt(1, currentOrder.getId_order());
                    ps3.executeUpdate();
                }

                conn.commit();
                showAlert(Alert.AlertType.INFORMATION, "Успех", "Заказ удален, товары возвращены на склад.");
                handleBack();

            } catch (SQLException e) {
                e.printStackTrace();
                showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось удалить заказ: " + e.getMessage());
            }
        }
    }

    @FXML
    private void handleBack() {
        ((Stage) orderIdField.getScene().getWindow()).close();
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}