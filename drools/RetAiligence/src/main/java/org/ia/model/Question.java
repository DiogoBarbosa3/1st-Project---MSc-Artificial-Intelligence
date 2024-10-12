package org.ia.model;

public class Question {

    // non static vars
    private String evidence;
    private String value;

    public Question(String evidence, String value) {
        this.evidence = evidence;
        this.value = value;
    }

    public String getEvidence() {
        return evidence;
    }

    public void setEvidence(String evidence) {
        this.evidence = evidence;
    }

    public String isValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }

    @Override
    public String toString() {
        return "Question{" +
                "evidence='" + evidence + '\'' +
                ", value=" + value +
                '}';
    }
}
