package org.ia.server;

import org.kie.api.KieBase;
import org.kie.api.KieServices;
import org.kie.api.builder.Message;
import org.kie.api.builder.Results;
import org.kie.api.definition.KiePackage;
import org.kie.api.definition.rule.Rule;
import org.kie.api.runtime.KieContainer;
import org.kie.api.runtime.KieSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class DroolsSingleton {

    private static final Logger LOGGER = LoggerFactory.getLogger(DroolsSingleton.class);
    private final KieBase kieBase;

    // Singleton Logic
    private static DroolsSingleton instance;
    private DroolsSingleton() {
        KieServices kieServices = KieServices.Factory.get();

        KieContainer kContainer = kieServices.getKieClasspathContainer();
        Results verifyResults = kContainer.verify();
        for (Message m : verifyResults.getMessages()) {
            LOGGER.info("{}", m);
        }

        LOGGER.info("Creating kieBase");
        KieBase kieBase = kContainer.getKieBase();

        LOGGER.info("There should be rules: ");
        for (KiePackage kp : kieBase.getKiePackages()) {
            for (Rule rule : kp.getRules()) {
                LOGGER.info("kp {} rule {}", kp, rule.getName());
            }
        }
        this.kieBase = kieBase;
    }
    public static DroolsSingleton getInstance() {
        if (instance == null) {
            instance = new DroolsSingleton();
        }
        return instance;
    }

    public static KieSession createKeySession() {
        return getInstance().kieBase.newKieSession();
    }
}
