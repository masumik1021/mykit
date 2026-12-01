package model;

public class AnswerQuizLogic {

    public boolean execute(int answer, Quiz quiz, QuizModel quizModel) {

        if (answer == quiz.getAnswer()) {
            quizModel.setScore(quizModel.getScore() + 1);
            return true;
        }

        return false;
    }
}