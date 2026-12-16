package com.example.demo1;

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Node;
import javafx.scene.control.Alert;
import javafx.scene.control.Button;
import javafx.scene.control.ButtonType;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.stage.Stage;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderItemsView {

    @FXML private Label orderInfoLabel;
    @FXML private Label dateLabel;
    @FXML private ListView<Node> itemsListView;
    @FXML private Button deleteOrderBtn;

    private DBHandler dbHandler = new DBHandler();
    private OrderSum currentOrder;

    public void initData(OrderSum order) {
        this.currentOrder = order;
        orderInfoLabel.setText("Заказ №" + order.getNum_order() + " | Клиент: " + order.getClientName());
        dateLabel.setText("Дата оформления: " + order.getData_order());

        setupPermissions();
        loadOrderItems();
    }

    private void setupPermissions() {
        String role = ShoesList.currentUser != null ? ShoesList.currentUser.getRole() : "";
        boolean canDelete = "Администратор".equals(role) || "Менеджер".equals(role);
        if (deleteOrderBtn != null) {
            deleteOrderBtn.setVisible(canDelete);
            deleteOrderBtn.setManaged(canDelete);
        }
    }

    private void loadOrderItems() {
        itemsListView.getItems().clear();

        // ВАЖНО: фильтруем по id_order, а не по num_order (num_order не уникален!)
        String sql = "SELECT oi.id_order_items, si.id_stock_items, p.name_product, s.sizes, oi.count, oi.price " +
                "FROM order_items oi " +
                "JOIN stock_items si ON oi.id_stock_items = si.id_stock_items " +
                "JOIN product p ON si.id_product = p.id_product " +
                "JOIN sizes s ON si.id_sizes = s.id_sizes " +
                "WHERE oi.id_order = ?";

        try (Connection conn = dbHandler.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, currentOrder.getId_order());

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem(
                            rs.getInt("id_order_items"),
                            rs.getInt("id_stock_items"),
                            rs.getString("name_product"),
                            rs.getString("sizes"),
                            rs.getInt("count"),
                            rs.getDouble("price")
                    );

                    FXMLLoader loader = new FXMLLoader(getClass().getResource("OrderItemCard.fxml"));
                    Node card = loader.load();
                    OrderItemCard controller = loader.getController();
                    controller.setData(item, currentOrder);
                    itemsListView.getItems().add(card);
                }

                if (itemsListView.getItems().isEmpty()) {
                    itemsListView.getItems().add(new Label("В этом заказе нет товаров."));
                }
            }
        } catch (SQLException | IOException e) {
            e.printStackTrace();
            showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось загрузить позиции заказа: " + e.getMessage());
        }
    }

    @FXML
    private void handleDeleteOrder() {
        Alert confirm = new Alert(Alert.AlertType.CONFIRMATION);
        confirm.setTitle("Удаление заказа");
        confirm.setHeaderText(null);
        confirm.setContentText("Удалить заказ №" + currentOrder.getNum_order()
                + " со всеми позициями? Остатки вернутся на склад.");
        if (confirm.showAndWait().orElse(ButtonType.CANCEL) != ButtonType.OK) {
            return;
        }

        Connection conn = null;
        try {
            conn = dbHandler.getConnection();
            conn.setAutoCommit(false);

            // 1. Возвращаем остатки на склад (важно: si.count явно)
            String returnStockSql = "UPDATE stock_items si SET count = si.count + oi.count " +
                    "FROM order_items oi " +
                    "WHERE si.id_stock_items = oi.id_stock_items AND oi.id_order = ?";
            try (PreparedStatement ps = conn.prepareStatement(returnStockSql)) {
                ps.setInt(1, currentOrder.getId_order());
                ps.executeUpdate();
            }

            // 2. Удаляем позиции
            try (PreparedStatement ps = conn.prepareStatement(
                    "DELETE FROM order_items WHERE id_order = ?")) {
                ps.setInt(1, currentOrder.getId_order());
                ps.executeUpdate();
            }

            // 3. Удаляем сам заказ
            try (PreparedStatement ps = conn.prepareStatement(
                    "DELETE FROM orders WHERE id_orders = ?")) {
                ps.setInt(1, currentOrder.getId_order());
                ps.executeUpdate();
            }

            conn.commit();
            showAlert(Alert.AlertType.INFORMATION, "Успех",
                    "Заказ удалён, остатки возвращены на склад.");
            handleBack();

        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось удалить заказ: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @FXML
    private void handleBack() {
        ((Stage) itemsListView.getScene().getWindow()).close();
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}