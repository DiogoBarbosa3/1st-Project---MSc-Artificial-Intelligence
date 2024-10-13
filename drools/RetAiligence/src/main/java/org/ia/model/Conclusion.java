package org.ia.model;

public class Conclusion {
    // The conclusion message
    private final String message;
    // Martelo para o type funcionar na Frontend por causa do prolog
    public String type;

    public Conclusion(String message) {
        this.message = message;
    }

    public String getMessage() {
        return message;
    }

    public String toString() {
        return "Message: " + message;
    }
}
