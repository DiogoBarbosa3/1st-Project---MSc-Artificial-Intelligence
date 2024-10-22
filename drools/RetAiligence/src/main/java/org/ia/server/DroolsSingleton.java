package org.ia.server;

import org.kie.api.KieServices;
import org.kie.api.builder.Message;
import org.kie.api.builder.Results;
import org.kie.api.definition.KiePackage;
import org.kie.api.definition.rule.Rule;
import org.kie.api.event.rule.DefaultAgendaEventListener;
import org.kie.api.runtime.KieContainer;
import org.kie.api.runtime.KieSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class DroolsSingleton {

    private static final Logger LOGGER = LoggerFactory.getLogger(DroolsSingleton.class);
    private final KieContainer kieContainer;
    private KieSession kieSession;

    // Singleton Logic
    private static DroolsSingleton instance;

    private DroolsSingleton() {
        KieServices kieServices = KieServices.Factory.get();

        // Create a new Kie Container and verify the results
        KieContainer kieContainer = kieServices.getKieClasspathContainer();
        Results verifyResults = kieContainer.verify();
        for (Message m : verifyResults.getMessages()) {
            LOGGER.info("{}", m);
        }

        LOGGER.info("-------------------- RULES --------------------");
        // Print the Kie Packages and Rules
        for (KiePackage kp : kieContainer.getKieBase().getKiePackages()) {
            LOGGER.info("KiePackage: {}", kp.getName());
            for (Rule r : kp.getRules()) {
                LOGGER.info("Rule: {}", r.getName());
            }
        }
        LOGGER.info("------------------ END RULES -----------------");

        // Set the Kie Container
        this.kieContainer = kieContainer;
    }

    public static DroolsSingleton getInstance() {
        if (instance == null) {
            instance = new DroolsSingleton();
        }
        return instance;
    }

    // Create a new Kie Session
    public KieSession createKeySession() {
        // Check if the Kie Session is null
        if (this.kieSession != null) {
            this.kieSession.dispose();
        }
        // Create a new Kie Session
        this.kieSession = getInstance().kieContainer.newKieSession();
        // Deprecated
        // RuleExecutionListener listener = new RuleExecutionListener();
        // this.kieSession.addEventListener(listener);
        return this.kieSession;
    }

    // Get the Kie Session
    public KieSession getKieSession() {
        return this.kieSession;
    }

    // Get the EventListener of the session
    @Deprecated
    public RuleExecutionListener getRuleExecutionListener() {
        return (RuleExecutionListener) this.kieSession.getAgendaEventListeners().stream()
                .filter(RuleExecutionListener.class::isInstance)
                .findFirst()
                .orElse(null);
    }
}
