package com.example.demo1;

import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Node;
import javafx.scene.control.Alert;
import javafx.scene.control.ComboBox;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.stage.Stage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CartView {

    @FXML private ListView<Node> cartListView;
    @FXML private Label totalLabel;
    @FXML private ComboBox<User> clientComboBox;
    @FXML private Label clientLabel;

    private DBHandler dbHandler = new DBHandler();

    @FXML
    public void initialize() {
        setupClientComboBox();
        refreshCart();
    }

    private void setupClientComboBox() {
        if (clientComboBox == null) return;

        String role = ShoesList.currentUser != null ? ShoesList.currentUser.getRole() : "";
        boolean canChooseClient = "Администратор".equals(role) || "Менеджер".equals(role);

        if (!canChooseClient) {
            clientComboBox.setVisible(false);
            clientComboBox.setManaged(false);
            if (clientLabel != null) {
                clientLabel.setVisible(false);
                clientLabel.setManaged(false);
            }
            return;
        }

        String sql = "SELECT u.id_user, u.last_name, u.name, u.patronymic, r.role " +
                "FROM \"user\" u " +
                "JOIN \"role\" r ON u.role = r.id_role " +
                "WHERE r.role = 'Авторизованный пользователь' " +
                "ORDER BY u.last_name";

        try (Connection conn = dbHandler.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                clientComboBox.getItems().add(new User(
                        rs.getInt("id_user"),
                        rs.getString("last_name"),
                        rs.getString("name"),
                        rs.getString("patronymic"),
                        rs.getString("role")
                ));
            }

            if (!clientComboBox.getItems().isEmpty()) {
                clientComboBox.getSelectionModel().selectFirst();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            showAlert("Ошибка", "Не удалось загрузить список клиентов: " + e.getMessage());
        }
    }

    public void refreshCart() {
        cartListView.getItems().clear();

        for (CartItem item : Cart.items) {
            try {
                FXMLLoader loader = new FXMLLoader(getClass().getResource("CartItemCard.fxml"));
                Node node = loader.load();

                CartItemCard card = loader.getController();
                card.setData(item, this);

                cartListView.getItems().add(node);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        updateTotal();
    }

    public void updateTotal() {
        totalLabel.setText(String.format("Итого: %.2f руб.", Cart.getTotalSum()));
    }

    @FXML
    private void handleCheckout() {
        if (Cart.items.isEmpty()) {
            showAlert("Ошибка", "Корзина пуста.");
            return;
        }

        List<CartItem> itemsToOrder = new ArrayList<>(Cart.items);

        String role = ShoesList.currentUser != null ? ShoesList.currentUser.getRole() : "";
        boolean canChooseClient = "Администратор".equals(role) || "Менеджер".equals(role);

        User selectedClient;
        if (canChooseClient) {
            selectedClient = clientComboBox != null ? clientComboBox.getValue() : null;
            if (selectedClient == null) {
                showAlert("Ошибка", "Выберите клиента для оформления заказа.");
                return;
            }
        } else {
            selectedClient = ShoesList.currentUser;
            if (selectedClient == null) {
                showAlert("Ошибка", "Пользователь не авторизован.");
                return;
            }
        }

        // Проставляем выбранного клиента всем позициям корзины
        for (CartItem item : itemsToOrder) {
            item.setClient(selectedClient);
        }

        int clientId = selectedClient.getId_user();
        Connection conn = null;

        try {
            conn = dbHandler.getConnection();
            conn.setAutoCommit(false);

            // 1. Проверка и блокировка остатков по всем позициям
            String lockStockSql = "SELECT count FROM stock_items WHERE id_stock_items = ? FOR UPDATE";
            for (CartItem item : itemsToOrder) {
                int stockId = item.getStockItem().getId_stock_items();
                try (PreparedStatement ps = conn.prepareStatement(lockStockSql)) {
                    ps.setInt(1, stockId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next() || rs.getInt("count") < item.getQuantity()) {
                            conn.rollback();
                            showAlert("Ошибка", "Недостаточно товара на складе для позиции: "
                                    + item.getShoes().getName_product());
                            return;
                        }
                    }
                }
            }

            // 2. Следующий номер заказа
            int nextNumOrder = 1;
            String getMaxNumSql = "SELECT COALESCE(MAX(num_order), 0) + 1 AS next_num FROM orders";
            try (PreparedStatement ps = conn.prepareStatement(getMaxNumSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    nextNumOrder = rs.getInt("next_num");
                }
            }

            // 3. Создаём заказ
            int orderId;
            String insertOrder = "INSERT INTO orders (num_order, data_order, id_user) " +
                    "VALUES (?, CURRENT_DATE, ?) RETURNING id_orders";
            try (PreparedStatement ps = conn.prepareStatement(insertOrder)) {
                ps.setInt(1, nextNumOrder);
                ps.setInt(2, clientId);
                try (ResultSet rs = ps.executeQuery()) {
                    rs.next();
                    orderId = rs.getInt("id_orders");
                }
            }

            // 4. Вставляем ВСЕ позиции заказа и списываем остатки
            String insertItem = "INSERT INTO order_items (id_order, id_stock_items, count, price) VALUES (?, ?, ?, ?)";
            String updateStock = "UPDATE stock_items SET count = count - ? WHERE id_stock_items = ?";

            for (CartItem item : itemsToOrder) {
                try (PreparedStatement ps = conn.prepareStatement(insertItem)) {
                    ps.setInt(1, orderId);
                    ps.setInt(2, item.getStockItem().getId_stock_items());
                    ps.setInt(3, item.getQuantity());
                    ps.setDouble(4, item.getPrice());
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = conn.prepareStatement(updateStock)) {
                    ps.setInt(1, item.getQuantity());
                    ps.setInt(2, item.getStockItem().getId_stock_items());
                    ps.executeUpdate();
                }
            }

            conn.commit();
            Cart.clear();
            refreshCart();

            showAlert("Успех", "Заказ успешно оформлен! Номер заказа: " + nextNumOrder);
            ((Stage) totalLabel.getScene().getWindow()).close();

        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            showAlert("Ошибка", "Не удалось оформить заказ: " + e.getMessage());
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
        ((Stage) totalLabel.getScene().getWindow()).close();
    }

    private void showAlert(String title, String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}