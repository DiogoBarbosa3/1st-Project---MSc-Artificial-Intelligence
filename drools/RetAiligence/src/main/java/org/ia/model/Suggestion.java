package org.ia.model;

public class Suggestion {
    private static final String DEFAULT_EXPLANATION = "Alinhar com o Prolog.";

    // The suggestion
    private final String suggestion;
    // The timestamp of the suggestion
    private final long timestamp;
    // The explanation for the suggestion
    private String explanation = DEFAULT_EXPLANATION;
    private final String type = "sugestao";

    public Suggestion(String suggestion) {
        this.suggestion = suggestion;
        timestamp = System.currentTimeMillis();
    }

    public Suggestion(String suggestion, String explanation) {
        this.suggestion = suggestion;
        this.explanation = explanation;
        timestamp = System.currentTimeMillis();
    }

    public long getTimestamp() {
        return timestamp;
    }

    public String getSuggestion() {
        return suggestion;
    }

    public String toString() {
        return "Suggestion: " + suggestion;
    }
}
