package org.ia.explanation;

import org.ia.model.Question;

import java.util.List;

public class HowExplanation {

    private StringBuilder msg ;
    private String rule;
    private List<String> lst;

    public HowExplanation() {
        msg = new StringBuilder();
    }

    public String buildMessageExplanation(String ruleName, List<Question> lst) {

        msg.append("Rule obtained: " + ruleName);
        msg.append(" and the reason is: ");

        for (Question question : lst) {
            msg.append(question.getText());
            msg.append("\n");
        }

        return msg.toString();
    }
}
