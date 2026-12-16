package com.example.demo1;

import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.TextField;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Authorization {
    DBHandler dbHandler = new DBHandler();
    @FXML
    private TextField loginField;

    @FXML
    private void handleSingIn(){
        String login = loginField.getText().trim();

        if(login.isEmpty()){
            showAlert("Ошибка", "Логин не может быть пустым");
            return;
        }

        User user = autentisicate(login);
        if(user != null){
            ShoesList.currentUser = user;
            openShoesLict();
        }else {
            showAlert("Ошибка", "Неверный логин");
        }
    }

    public void handGuestSing(){
        ShoesList.currentUser = new User(0, " ", " ", " ", "Неавторизованный клиент");
        openShoesLict();
    }

    private User autentisicate(String login){
        String sql = "SELECT u.id_user, u.last_name, u.name, u.patronymic, r.role " +
                "FROM \"user\" u " +
                "JOIN \"role\" r ON u.role = r.id_role " +
                "WHERE u.login = ?";
        try (Connection con = dbHandler.getConnection()){
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, login);
            ResultSet rs = stmt.executeQuery();
            if(rs.next()){
                int id_user = rs.getInt("id_user");
                String last_name = rs.getString("last_name");
                String name = rs.getString("name");
                String patronymic = rs.getString("patronymic");
                String role = rs.getString("role");
                return new User(id_user, last_name, name, patronymic, role);
            }
        } catch (Exception e) {
            System.out.println("Ошибка при аутентификации " + e.getMessage());
        }
        return null;
    }

    private void showAlert(String title, String message){
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    public void openShoesLict(){
        try {
            ShoesLict();
        } catch (IOException e) {
            showAlert("Ошибка", "Не удалось открыть список товаров");
        }
    }

    public void ShoesLict() throws IOException {
        HelloController.openForm("ShoesLict.fxml", "Чудо Обувь");
        loginField.getScene().getWindow().hide();
    }
}
