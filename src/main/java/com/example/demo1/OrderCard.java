package com.example.demo1;

import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.stage.Stage;

import java.io.File;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderCard {

    @FXML private TextField category;
    @FXML private TextArea composition;
    @FXML private Spinner<Integer> count;
    @FXML private TextArea description;
    @FXML private Label fullName;
    @FXML private ImageView imageCardOrder;
    @FXML private TextField name;
    @FXML private Label price;
    @FXML private ComboBox<StockItem> size;

    @FXML private ComboBox<User> clientComboBox;

    private DBHandler dbHandler = new DBHandler();
    private Shoes currentShoes;
    private User currentUser;

    @FXML
    public void initialize() {
        SpinnerValueFactory<Integer> valueFactory = new SpinnerValueFactory.IntegerSpinnerValueFactory(1, 1, 1);
        count.setValueFactory(valueFactory);

        size.getSelectionModel().selectedItemProperty().addListener((obs, oldVal, newVal) -> {
            if (newVal != null) {
                SpinnerValueFactory<Integer> newFactory =
                        new SpinnerValueFactory.IntegerSpinnerValueFactory(1, newVal.getCount(), 1);
                count.setValueFactory(newFactory);
            }
        });
    }

    public void initData(Shoes shoes, User user) {
        this.currentShoes = shoes;
        this.currentUser = user;

        name.setText(shoes.getManufacturer() + " | " + shoes.getName_product());
        category.setText(shoes.getCategory());
        description.setText(shoes.getDescription());
        composition.setText(shoes.getComposition());

        double finalPrice = shoes.isHasRecentOrders() ? shoes.getPrice() : shoes.getPrice() * 0.75;
        price.setText(String.format("%.2f руб.", finalPrice));

        if (user != null) {
            fullName.setText(user.getLast_name() + " " + user.getName() + " " + user.getPatronymic());
        }

        String path = shoes.getImage();
        if(path != null && !path.isEmpty()){
            File file = new File(path);
            imageCardOrder.setImage(new Image(file.toURI().toString()));
        }

        setupClientComboBox();
        loadSizesFromDatabase();
    }

    private void setupClientComboBox() {
        String role = currentUser.getRole();

        if ("Авторизованный пользователь".equals(role)) {
            clientComboBox.getItems().add(currentUser);
            clientComboBox.getSelectionModel().select(currentUser);
            clientComboBox.setDisable(true);
        } else {
            // Менеджер и администратор выбирают клиента в корзине
            clientComboBox.setVisible(false);
            clientComboBox.setManaged(false);
        }
    }

    private void loadSizesFromDatabase() {
        size.getItems().clear();
        String sql = "SELECT si.id_stock_items, s.sizes, si.count " +
                "FROM stock_items si " +
                "JOIN sizes s ON si.id_sizes = s.id_sizes " +
                "WHERE si.id_product = ? AND si.count > 0";

        try (Connection conn = dbHandler.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, currentShoes.getId_product());
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                size.getItems().add(new StockItem(
                        rs.getInt("id_stock_items"),
                        rs.getString("sizes"),
                        rs.getInt("count")
                ));
            }

            if (!size.getItems().isEmpty()) {
                size.getSelectionModel().selectFirst();
            } else {
                showAlert(Alert.AlertType.WARNING, "Внимание", "Товара нет в наличии!");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            showAlert(Alert.AlertType.ERROR, "Ошибка", "Не удалось загрузить размеры: " + e.getMessage());
        }
    }

    @FXML
    private void handleAddToCart() {
        StockItem selectedSize = size.getValue();
        if (selectedSize == null) {
            showAlert(Alert.AlertType.WARNING, "Ошибка", "Выберите размер.");
            return;
        }

        int quantity = count.getValue();
        double finalPrice = currentShoes.isHasRecentOrders()
                ? currentShoes.getPrice()
                : currentShoes.getPrice() * 0.75;

        if (quantity > selectedSize.getCount()) {
            showAlert(Alert.AlertType.WARNING, "Ошибка", "Недостаточно товара на складе.");
            return;
        }

        String role = currentUser.getRole();
        boolean isClient = "Авторизованный пользователь".equals(role);

        User selectedClient;
        if (isClient) {
            selectedClient = clientComboBox.getValue();
            if (selectedClient == null) {
                showAlert(Alert.AlertType.WARNING, "Ошибка", "Выберите клиента для оформления заказа.");
                return;
            }
        } else {
            // Временная заглушка, реальный клиент выбирается в корзине
            selectedClient = currentUser;
        }

        for (CartItem item : Cart.items) {
            boolean sameProduct = item.getShoes().getId_product() == currentShoes.getId_product();
            boolean sameSize = item.getStockItem().getId_stock_items() == selectedSize.getId_stock_items();
            boolean sameClient = !isClient || item.getClient().getId_user() == selectedClient.getId_user();

            if (sameProduct && sameSize && sameClient) {
                int newQuantity = item.getQuantity() + quantity;
                if (newQuantity > selectedSize.getCount()) {
                    showAlert(Alert.AlertType.WARNING, "Ошибка", "Превышен остаток на складе.");
                    return;
                }
                item.setQuantity(newQuantity);
                showAlert(Alert.AlertType.INFORMATION, "Успех", "Количество обновлено в корзине.");
                ((Stage) name.getScene().getWindow()).close();
                return;
            }
        }

        Cart.items.add(new CartItem(currentShoes, selectedSize, quantity, finalPrice, selectedClient));
        showAlert(Alert.AlertType.INFORMATION, "Успех", "Товар добавлен в корзину.");
        ((Stage) name.getScene().getWindow()).close();
    }

    @FXML
    private void handleBack() {
        ((Stage) name.getScene().getWindow()).close();
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}