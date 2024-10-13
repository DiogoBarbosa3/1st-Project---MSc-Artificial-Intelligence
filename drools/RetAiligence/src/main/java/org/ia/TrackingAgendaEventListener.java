package org.ia;

import org.drools.core.event.DefaultAgendaEventListener;
import org.ia.explanation.HowExplanation;
import org.ia.model.Question;
import org.kie.api.definition.rule.Rule;
import org.kie.api.event.rule.AfterMatchFiredEvent;

import java.util.ArrayList;
import java.util.List;

public class TrackingAgendaEventListener extends DefaultAgendaEventListener {

    private List<Question> lhs = new ArrayList<Question>();
    private List<Question> rhs = new ArrayList<Question>();
    private HowExplanation howExplanation;

    public void resetLhs() {
        lhs.clear();
    }

    public void addLhs(Question f) {
        lhs.add(f);
    }

    public void resetRhs() {
        rhs.clear();
    }

    public void addRhs(Question f) {
        rhs.add(f);
    }

    @Override
    public void afterMatchFired(AfterMatchFiredEvent event) {
        Rule rule = event.getMatch().getRule();
        String ruleName = rule.getName();


        List <Object> list = event.getMatch().getObjects();

        for (Object e : list) {
            if (e instanceof Question) {
                lhs.add((Question) e);
            }
        }

        for (Question q : rhs){
            howExplanation = new HowExplanation();
            String how = howExplanation.buildMessageExplanation(ruleName,lhs);


        }

        resetLhs();
        resetRhs();

    }
}
