package org.ia.model;

import java.util.List;

public class Question {
    // The default explanation for the question
    private static final String DEFAULT_EXPLANATION = "Não foi fornecida uma explicação para esta pergunta.";

    // The question text
    private final String text;
    // The options for the question
    private final List<String> options;
    // The timestamp for the question
    private final long timestamp;
    // The explanation for the question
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
        this.timestamp = System.currentTimeMillis();
        this.explanation = explanation;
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
