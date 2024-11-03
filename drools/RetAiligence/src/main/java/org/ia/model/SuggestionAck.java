package org.ia.model;

public class SuggestionAck {
    private final String suggestionAck;

    public SuggestionAck(String suggestion) {
        this.suggestionAck = suggestion;
    }

    public String getSuggestionAck() {
        return suggestionAck;
    }

    public String toString() {
        return "SuggestionAck: " + suggestionAck;
    }
}
