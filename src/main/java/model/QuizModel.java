package model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class QuizModel implements Serializable {

    private String genre;
    private int questionNo;
    private int score;
    private List<Quiz> quizList;
    private List<Boolean> correctList;

    // コンストラクタ
    public QuizModel(String genre, List<Quiz> quizList) {
        this.genre = genre;
        this.quizList = quizList;
        this.questionNo = 0;
        this.score = 0;
        this.correctList = new ArrayList<>();
    }

    // getter
    public String getGenre() {
        return genre;
    }

    public int getQuestionNo() {
        return questionNo;
    }

    public int getScore() {
        return score;
    }

    public List<Quiz> getQuizList() {
        return quizList;
    }
    
    public List<Boolean> getCorrectList() {
        return correctList;
    }

    // setter
    public void setQuestionNo(int questionNo) {
        this.questionNo = questionNo;
    }

    public void setScore(int score) {
        this.score = score;
    }
}