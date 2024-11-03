package org.ia.model;

public class Suggestion {
    private static final String DEFAULT_EXPLANATION = "Não foi fornecida uma explicação para esta sugestão.";
    private final String text;
    private final long timestamp;
    private String explanation = DEFAULT_EXPLANATION;
    private final String type = "sugestao";

    public Suggestion(String suggestion) {
        this.text = suggestion;
        timestamp = System.currentTimeMillis();
    }

    public Suggestion(String suggestion, String explanation) {
        this.text = suggestion;
        this.explanation = explanation;
        timestamp = System.currentTimeMillis();
    }

    public long getTimestamp() {
        return timestamp;
    }

    public String getSuggestion() {
        return text;
    }

    public String getExplanation() {
        return explanation;
    }

    public String toString() {
        return "Suggestion: " + text;
    }
}
