package com.example.demo1;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Node;
import javafx.scene.control.*;
import javafx.scene.input.KeyEvent;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Comparator;

public class ShoesList {
    static User currentUser;

    @FXML private ComboBox<String> categoryBox;
    @FXML private Label fullLabel;
    @FXML private Button orderBut;
    @FXML private ComboBox<String> priceBox;
    @FXML private Label roleLabel;
    @FXML private TextField searchField;
    @FXML private ListView<Node> shoesListView;
    @FXML private Button cartBut;

    private DBHandler dbHandler = new DBHandler();
    private ArrayList<Shoes> allShoes = new ArrayList<>();
    private ArrayList<Shoes> shoesArrayList = new ArrayList<>();

    public void initialize(){
        if(currentUser != null){
            String fullName = currentUser.getLast_name() + " " + currentUser.getName() + " " + currentUser.getPatronymic();
            fullLabel.setText(fullName);
            roleLabel.setText(currentUser.getRole());

            if("Неавторизованный клиент".equals(currentUser.getRole())){
                setGuestMode(true);
            } else if ("Авторизованный пользователь".equals(currentUser.getRole())) {
                setClientMode(true);
            } else if ("Менеджер".equals(currentUser.getRole()) || "Администратор".equals(currentUser.getRole())) {
                setManagerMode(true);
            }
        }

        try {
            priceBox.getItems().addAll("Без сортировки", "По возрастанию цены товара", "По убыванию цены товара");
            priceBox.getSelectionModel().selectFirst();
            loadCategory();
            loadFilteredShoes();
        } catch (Exception e) {
            e.printStackTrace();
            showAlert("Ошибка", "Не удалось загрузить данные " + e.getMessage());
        }
    }

    private void loadFilteredShoes() throws SQLException, IOException {
        String searchTerm = searchField.getText().trim();
        String likePettern = "%" + searchTerm + "%";

        String sql = "SELECT prod.id_product, prod.name_product, prod.description, prod.composition, prod.price, " +
                "prod.image, cat.category, man.manufacturer, SUM(st.count) AS total_count, " +
                "EXISTS ( " +
                "   SELECT 1 FROM order_items oi " +
                "   JOIN orders o ON oi.id_order = o.id_orders " +
                "   JOIN stock_items si ON oi.id_stock_items = si.id_stock_items " +
                "   WHERE si.id_product = prod.id_product " +
                "   AND CAST(o.data_order AS DATE) >= DATE_TRUNC('month', CURRENT_DATE - INTERVAL '1 month') " +
                "   AND CAST(o.data_order AS DATE) < DATE_TRUNC('month', CURRENT_DATE) " +
                ") AS has_recent_orders " +
                "FROM product prod " +
                "JOIN category cat ON prod.category = cat.id_category " +
                "JOIN manufacturer man ON prod.manufacturer = man.id_manufacturer " +
                "LEFT JOIN stock_items st ON prod.id_product = st.id_product " +
                "WHERE (prod.name_product ILIKE ? OR prod.description ILIKE ?) " +
                "GROUP BY prod.id_product, prod.name_product, prod.description, prod.composition, " +
                "prod.price, prod.image, cat.category, man.manufacturer";

        Connection conn = dbHandler.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql);
        for(int i = 1; i <= 2; i++){
            stmt.setString(i, likePettern);
        }
        ResultSet rs = stmt.executeQuery();
        createShoesList(rs);

        String selectedCategory = categoryBox.getValue();
        if(selectedCategory != null && !selectedCategory.equals("Все категории")){
            shoesArrayList.clear();
            for(Shoes s : allShoes){
                if(s.getCategory().equals(selectedCategory)){
                    shoesArrayList.add(s);
                }
            }
        }else {
            shoesArrayList = new ArrayList<>(allShoes);
        }

        String sortPrice = priceBox.getValue();
        if ("По возрастанию цены товара".equals(sortPrice)) {
            shoesArrayList.sort(Comparator.comparingDouble(s -> s.isHasRecentOrders() ? s.getPrice() : s.getPrice() * 0.75));
        } else if ("По убыванию цены товара".equals(sortPrice)) {
            shoesArrayList.sort(Comparator.comparingDouble((Shoes s) -> s.isHasRecentOrders() ? s.getPrice() : s.getPrice() * 0.75).reversed());
        }

        loadShoesInLn();
        stmt.close();
    }

    public void createShoesList(ResultSet rs) throws SQLException {
        allShoes.clear();
        while (rs.next()){
            int id_product = rs.getInt("id_product");
            String category = rs.getString("category");
            int count = rs.getInt("total_count");
            String image = rs.getString("image");
            String name_product = rs.getString("name_product");
            String manufacturer = rs.getString("manufacturer");
            String description = rs.getString("description");
            String composition = rs.getString("composition");
            double price = rs.getDouble("price");
            boolean hasRecentOrders = rs.getBoolean("has_recent_orders");

            Shoes shoes = new Shoes(id_product, category, count, image, name_product, manufacturer, description,
                    composition, price, hasRecentOrders);
            allShoes.add(shoes);
        }
        rs.close();
        shoesArrayList = new ArrayList<>(allShoes);
    }

    private void loadCategory() throws SQLException {
        categoryBox.getItems().clear();
        categoryBox.getItems().add("Все категории");
        dbHandler.DBConnection();
        String query = "SELECT category FROM category";
        ResultSet rs = dbHandler.executeQuery(query);
        while (rs.next()){
            String category = rs.getString("category");
            categoryBox.getItems().add(category);
        }
        rs.close();
        categoryBox.getSelectionModel().selectFirst();
    }

    public void loadShoesInLn() throws IOException {
        shoesListView.getItems().clear();
        for(Shoes s : shoesArrayList){
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("ShoesCard.fxml"));
            Node root = fxmlLoader.load();
            ShoesCard controller = fxmlLoader.getController();

            if(s.getCount() <= 3){
                root.setStyle("-fx-background-color: #ff8080");
            }else {
                root.setStyle("");
            }

            controller.setShoesCardData(s);
            shoesListView.getItems().add(root);
        }
    }

    public void onSearchKeyReleased(KeyEvent keyEvent) throws SQLException, IOException {
        loadFilteredShoes();
    }

    public void onCortKeyReleased(ActionEvent actionEvent) throws SQLException, IOException {
        loadFilteredShoes();
    }

    public void onFilKeyReleased(ActionEvent actionEvent) throws SQLException, IOException {
        loadFilteredShoes();
    }

    @FXML
    public void openCart() {
        try {
            HelloController.openForm("CartView.fxml", "Корзина");
        } catch (IOException e) {
            showAlert("Ошибка", "Не удалось открыть корзину");
        }
    }

    @FXML
    public void openOrders() {
        try {
            HelloController.openForm("OrderList.fxml", "Заказы");
        } catch (IOException e) {
            showAlert("Ошибка", "Не удалось открыть список заказов");
        }
    }

    public void setGuestMode(boolean isGuest){
        boolean visible = !isGuest;
        searchField.setVisible(visible);
        fullLabel.setVisible(visible);
        categoryBox.setVisible(visible);
        priceBox.setVisible(visible);
        orderBut.setVisible(false);
        if (cartBut != null) cartBut.setVisible(false);
    }

    public void setClientMode(boolean isClient){
        searchField.setVisible(true);
        fullLabel.setVisible(true);
        categoryBox.setVisible(true);
        priceBox.setVisible(true);
        orderBut.setVisible(false);
        if (cartBut != null) cartBut.setVisible(true);
    }

    public void setManagerMode(boolean isManager){
        searchField.setVisible(true);
        fullLabel.setVisible(true);
        categoryBox.setVisible(true);
        priceBox.setVisible(true);
        orderBut.setVisible(true);
        if (cartBut != null) cartBut.setVisible(true);
    }

    public void Exit() throws IOException {
        HelloController.openForm("Authorization.fxml", "Авторизация");
        searchField.getScene().getWindow().hide();
    }

    private void showAlert(String title, String message){
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}