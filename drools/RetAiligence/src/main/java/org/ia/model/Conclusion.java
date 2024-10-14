package org.ia.model;

public class Conclusion {
    // The conclusion message
    private final String text;
    public String type;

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
