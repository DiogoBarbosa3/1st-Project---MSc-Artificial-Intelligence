package org.ia.model;

public class Response {
    private final String question;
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
