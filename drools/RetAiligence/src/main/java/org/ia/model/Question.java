package org.ia.model;

import java.util.List;

public class Question {
    // The question text
    private final String text;
    // The options for the question
    private final List<String> options;
    // The timestamp for the question
    private final long timestamp;
    private final String type = "pergunta";

    public Question(String text, List<String> options) {
        this.text = text;
        this.options = options;
        this.timestamp = System.currentTimeMillis();
    }

    // Getters
    public String getText() {
        return text;
    }

    public List<String> getOptions() {
        return options;
    }

    public long getTimestamp() {
        return timestamp;
    }

    public String toString() {
        return "Text: " + text + " Options: " + options;
    }
}
