package org.ia.server;

import org.kie.api.definition.rule.Rule;
import org.kie.api.event.rule.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Deprecated
public class RuleExecutionListener extends DefaultAgendaEventListener {

    private static final Logger LOGGER = LoggerFactory.getLogger(RuleExecutionListener.class);

    private Rule lastRuleFired;

    @Override
    public void afterMatchFired(AfterMatchFiredEvent event) {
        lastRuleFired = event.getMatch().getRule();
        LOGGER.info("Rule Fired: {}", lastRuleFired.getName());
    }

    public Rule getLastRuleFired() {
        return lastRuleFired;
    }
}
