package org.ia.model;

public class Suggestion {
    // The suggestion
    private final String suggestion;
    // The timestamp of the suggestion
    private final long timestamp;
    private final String type = "sugestao";

    public Suggestion(String suggestion) {
        this.suggestion = suggestion;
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
