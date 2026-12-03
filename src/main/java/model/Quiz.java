package model;

import java.io.Serializable;

public class Quiz implements Serializable {
	private static final long serialVersionUID = 1L;
	
    private int quizId;
    private String genre;
    private String question;
    private String choice1;
    private String choice2;
    private String choice3;
    private String choice4;
    private int answer;
    private String explanation;

    public Quiz() {
    }

    public Quiz(int quizId, String genre, String question,
                String choice1, String choice2,
                String choice3, String choice4,
                int answer, String explanation) {

        this.quizId = quizId;
        this.genre = genre;
        this.question = question;
        this.choice1 = choice1;
        this.choice2 = choice2;
        this.choice3 = choice3;
        this.choice4 = choice4;
        this.answer = answer;
        this.explanation = explanation;
    }

    public int getQuizId() {
        return quizId;
    }

    public void setQuizId(int quizId) {
        this.quizId = quizId;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getQuestion() {
        return question;
    }

    public void setQuestion(String question) {
        this.question = question;
    }

    public String getChoice1() {
        return choice1;
    }

    public void setChoice1(String choice1) {
        this.choice1 = choice1;
    }

    public String getChoice2() {
        return choice2;
    }

    public void setChoice2(String choice2) {
        this.choice2 = choice2;
    }

    public String getChoice3() {
        return choice3;
    }

    public void setChoice3(String choice3) {
        this.choice3 = choice3;
    }

    public String getChoice4() {
        return choice4;
    }

    public void setChoice4(String choice4) {
        this.choice4 = choice4;
    }

    public int getAnswer() {
        return answer;
    }

    public void setAnswer(int answer) {
        this.answer = answer;
    }

    public String getExplanation() {
        return explanation;
    }

    public void setExplanation(String explanation) {
        this.explanation = explanation;
    }
    
    
 // ★ 追加：正解の番号（1〜4）に対応する選択肢のテキストを返すメソッド
    public String getCorrectAnswerText() {
        switch (this.answer) {
            case 1: return this.choice1;
            case 2: return this.choice2;
            case 3: return this.choice3;
            case 4: return this.choice4;
            default: return "";
        }
    }
}
