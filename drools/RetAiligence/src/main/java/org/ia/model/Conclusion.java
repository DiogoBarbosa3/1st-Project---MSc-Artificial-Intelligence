package org.ia.model;

public class Conclusion {
    // The conclusion message
    private final String text;
    private final String type = "conclusao";

    public Conclusion(String message) {
        this.text = message;
    }

    public String getMessage() {
        return text;
    }

    public String toString() {
        return "Message: " + text;
    }
}
