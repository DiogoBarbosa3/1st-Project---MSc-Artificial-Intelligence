package org.ia.model;

public class Response {
    // The question that was answered
    private final String question;
    // The user's answer
    private final String answer;

    public Response(String question, String selectedOption) {
        this.question = question;
        this.answer = selectedOption;
    }

    // Getters
    public String getQuestion() {
        return question;
    }

    public String getAnswer() {
        return answer;
    }

    public String toString() {
        return "Question: '" + question + "' Answer: '" + answer + "'";
    }
}
