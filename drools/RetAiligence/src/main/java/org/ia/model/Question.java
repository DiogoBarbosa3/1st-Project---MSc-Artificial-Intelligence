package org.ia.model;

import java.util.List;

public class Question {
    private static final String DEFAULT_EXPLANATION = "Não foi fornecida uma explicação para esta pergunta.";

    private final String text;
    private final List<String> options;
    private final long timestamp;
    private String explanation = DEFAULT_EXPLANATION;

    private final String type = "pergunta";

    public Question(String text, List<String> options) {
        this.text = text;
        this.options = options;
        this.timestamp = System.currentTimeMillis();
    }

    public Question(String text, List<String> options, String explanation) {
        this.text = text;
        this.options = options;
        this.explanation = explanation;
        this.timestamp = System.currentTimeMillis();
    }

    // Getters
    public String getText() {
        return text;
    }

    public long getTimestamp() {
        return timestamp;
    }

    public String getType() {
        return type;
    }

    public List<String> getOptions() {
        return options;
    }

    public String getExplanation() {
        return explanation;
    }

    public String toString() {
        return "Text: " + text + " Options: " + options;
    }
}
