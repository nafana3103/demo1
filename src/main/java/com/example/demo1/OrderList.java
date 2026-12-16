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
import java.util.ArrayList;
import java.util.List;

public class OrderList {

    @FXML private ListView<Node> orderList;
    @FXML private Label fullName;
    @FXML private Button deleteBtn;

    private DBHandler dbHandler = new DBHandler();
    private List<OrderSum> orders = new ArrayList<>();

    @FXML
    public void initialize() {
        if (ShoesList.currentUser != null) {
            fullName.setText(ShoesList.currentUser.getLast_name() + " "
                    + ShoesList.currentUser.getName() + " "
                    + ShoesList.currentUser.getPatronymic());
        }

        setupPermissions();
        loadOrders();
    }

    private void setupPermissions() {
        String role = ShoesList.currentUser != null ? ShoesList.currentUser.getRole() : "";
        boolean canDelete = "Администратор".equals(role) || "Менеджер".equals(role);
        if (deleteBtn != null) {
            deleteBtn.setVisible(canDelete);
            deleteBtn.setManaged(canDelete);
        }
    }

    private void loadOrders() {
        orders.clear();
        orderList.getItems().clear();

        String sql = "SELECT MAX(o.id_orders) as id_order, o.num_order, o.data_order, " +
                "u.last_name, u.name, u.patronymic " +
                "FROM orders o " +
                "JOIN \"user\" u ON o.id_user = u.id_user ";

        boolean isClient = "Авторизованный пользователь".equals(ShoesList.currentUser.getRole());
        if (isClient) {
            sql += "WHERE o.id_user = ? ";
        }

        sql += "GROUP BY o.num_order, o.data_order, u.last_name, u.name, u.patronymic " +
                "ORDER BY o.num_order DESC";

        try (Connection conn = dbHandler.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            if (isClient) {
                pstmt.setInt(1, ShoesList.currentUser.getId_user());
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    String clientFullName = rs.getString("last_name") + " " +
                            rs.getString("name") + " " +
                            rs.getString("patronymic");

                    OrderSum or = new OrderSum(
                            rs.getInt("id_order"),
                            rs.getString("num_order"),
                            rs.getString("data_order"),
                            clientFullName);
                    orders.add(or);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось загрузить заказы: " + e.getMessage());
        }

        renderOrderCards();
    }

    private void renderOrderCards() {
        orderList.getItems().clear();
        if (orders.isEmpty()) {
            Label emptyLabel = new Label("Заказов пока нет.");
            emptyLabel.setStyle("-fx-font-size: 18px; -fx-padding: 20px;");
            orderList.getItems().add(emptyLabel);
            return;
        }

        for (OrderSum order : orders) {
            try {
                FXMLLoader loader = new FXMLLoader(getClass().getResource("OrderCardItem.fxml"));
                Node card = loader.load();
                OrderCardItem controller = loader.getController();
                controller.setData(order, this::loadOrders);
                orderList.getItems().add(card);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    @FXML
    private void handleDeleteOrder() {
        int index = orderList.getSelectionModel().getSelectedIndex();
        if (index < 0 || index >= orders.size()) {
            showAlert(Alert.AlertType.WARNING, "Ошибка", "Выберите заказ для удаления.");
            return;
        }

        OrderSum selectedOrder = orders.get(index);

        Alert confirm = new Alert(Alert.AlertType.CONFIRMATION);
        confirm.setTitle("Удаление заказа");
        confirm.setHeaderText(null);
        confirm.setContentText("Удалить заказ №" + selectedOrder.getNum_order()
                + " со всеми позициями? Остатки вернутся на склад.");
        if (confirm.showAndWait().orElse(ButtonType.CANCEL) != ButtonType.OK) {
            return;
        }

        Connection conn = null;
        try {
            conn = dbHandler.getConnection();
            conn.setAutoCommit(false);

            String numOrder = selectedOrder.getNum_order();

            // 1. Возвращаем остатки по всем позициям заказа
            String returnStockSql =
                    "UPDATE stock_items si " +
                            "SET count = si.count + oi.count " +
                            "FROM order_items oi " +
                            "JOIN orders o ON oi.id_order = o.id_orders " +
                            "WHERE si.id_stock_items = oi.id_stock_items " +
                            "  AND CAST(o.num_order AS varchar) = ?";
            try (PreparedStatement ps = conn.prepareStatement(returnStockSql)) {
                ps.setString(1, numOrder);
                ps.executeUpdate();
            }

            // 2. Удаляем позиции
            String deleteItemsSql =
                    "DELETE FROM order_items " +
                            "WHERE id_order IN (SELECT id_orders FROM orders WHERE CAST(num_order AS varchar) = ?)";
            try (PreparedStatement ps = conn.prepareStatement(deleteItemsSql)) {
                ps.setString(1, numOrder);
                ps.executeUpdate();
            }

            // 3. Удаляем все строки заказа с этим номером
            String deleteOrdersSql =
                    "DELETE FROM orders WHERE CAST(num_order AS varchar) = ?";
            try (PreparedStatement ps = conn.prepareStatement(deleteOrdersSql)) {
                ps.setString(1, numOrder);
                ps.executeUpdate();
            }

            conn.commit();

            showAlert(Alert.AlertType.INFORMATION, "Успех",
                    "Заказ №" + numOrder + " удалён, остатки возвращены на склад.");
            loadOrders();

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
        ((Stage) orderList.getScene().getWindow()).close();
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}