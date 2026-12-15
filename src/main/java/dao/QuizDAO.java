package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Quiz;

public class QuizDAO {

	private final String JDBC_URL = "jdbc:mysql://192.168.1.29:3306/keg_db";
//	private final String JDBC_URL = "jdbc:mysql://localhost:3306/keg_db";
	private final String DB_USER = "keg_user";
	private final String DB_PASS = "keg_pass";

	public List<Quiz> findByGenre(String genre) {

		List<Quiz> quizList = new ArrayList<>();
		//JDBCドライバを読み込む
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("JDBCドライバを読み込めませんでした");
		}

		try (Connection conn = DriverManager.getConnection(
				JDBC_URL, DB_USER, DB_PASS)) {

//			String sql = "SELECT * FROM QUIZZES "
//					+ "WHERE GENRE = ? "
//					+ "ORDER BY QUIZ_ID";
			String sql = "SELECT q.*, g.GENRE_NAME AS GENRE "
			        + "FROM QUIZZES q "
			        + "INNER JOIN GENRES g "
			        + "ON q.GENRE_ID = g.GENRE_ID "
			        + "WHERE g.GENRE_NAME = ? "
			        + "ORDER BY q.QUIZ_ID";
			
			PreparedStatement pStmt = conn.prepareStatement(sql);
			pStmt.setString(1, genre);

			ResultSet rs = pStmt.executeQuery();

			while (rs.next()) {
				Quiz quiz = new Quiz(
						rs.getInt("QUIZ_ID"),
						rs.getString("GENRE"),
						rs.getString("QUESTION"),
						rs.getString("CHOICE1"),
						rs.getString("CHOICE2"),
						rs.getString("CHOICE3"),
						rs.getString("CHOICE4"),
						rs.getInt("ANSWER"),
						rs.getString("EXPLANATION"));
				quizList.add(quiz);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}

		return quizList;
	}
	// 全ジャンルを取得
	public List<String> findAllGenres() {

	    List<String> genreList = new ArrayList<>();

	    // JDBCドライバを読み込む
	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	    } catch (ClassNotFoundException e) {
	        throw new IllegalStateException("JDBCドライバを読み込めませんでした");
	    }

	    try (Connection conn = DriverManager.getConnection(
	            JDBC_URL, DB_USER, DB_PASS)) {

//	        String sql = "SELECT DISTINCT GENRE FROM QUIZZES ORDER BY GENRE";
	    	String sql = "SELECT GENRE_NAME AS GENRE "
	    	        + "FROM GENRES "
	    	        + "ORDER BY GENRE_NAME";
	    	
	        PreparedStatement pStmt = conn.prepareStatement(sql);
	        ResultSet rs = pStmt.executeQuery();

	        while (rs.next()) {
	            genreList.add(rs.getString("GENRE"));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	        return null;
	    }

	    return genreList;
	}
}