package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.User;

public class UserDAO {

    //private final String JDBC_URL ="jdbc:mysql://localhost:3306/keg_db";
    private final String JDBC_URL = "jdbc:mysql://192.168.1.29:3306/keg_db";
    private final String DB_USER = "keg_user";
    private final String DB_PASS = "keg_pass";

    // ログイン認証・ユーザー情報取得
    public User findUser(String name, String pass) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("JDBCドライバを読み込めませんでした");
        }

        int lastScore = 0;

        String sql =
            "SELECT * FROM QUIZUSERS WHERE USER_ID = ? AND PASS = ?";

        try (
            Connection conn = DriverManager.getConnection(
                JDBC_URL, DB_USER, DB_PASS);

            PreparedStatement pStmt = conn.prepareStatement(sql)
        ) {

            pStmt.setString(1, name);
            pStmt.setString(2, pass);

            // SELECT文を実行
            try (ResultSet rs = pStmt.executeQuery()) {

                if (rs.next()) {
                    name = rs.getString("USER_ID");
                    pass = rs.getString("PASS");
                    lastScore = rs.getInt("LAST_SCORE");

                    return new User(name, pass, lastScore);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 前回の得点を更新
    public boolean updateLastScore(String name, int score) {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("JDBCドライバを読み込めませんでした");
        }

        String sql =
            "UPDATE QUIZUSERS SET LAST_SCORE = ? WHERE USER_ID = ?";

        try (
            Connection conn = DriverManager.getConnection(
                JDBC_URL, DB_USER, DB_PASS);

            PreparedStatement pStmt = conn.prepareStatement(sql)
        ) {

            pStmt.setInt(1, score);
            pStmt.setString(2, name);

            // UPDATE文を実行
            int result = pStmt.executeUpdate();

            // 更新成功判定
            return result == 1;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}