package org.ia.server;

import org.drools.core.ClassObjectFilter;
import org.ia.model.Conclusion;
import org.ia.model.Question;
import org.ia.model.StartCommand;
import org.ia.model.Suggestion;
import org.kie.api.definition.rule.Rule;
import org.kie.api.runtime.KieSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class DroolsUtils {

    private static final Logger LOGGER = LoggerFactory.getLogger(DroolsUtils.class);
    private static final String DEFAULT_EXPLANATION = "A pergunta foi feita para avançar o diagnóstico. Verifique o próximo passo recomendado.";

    public static void triggerStart() {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
        // Create the Start Command
        StartCommand startCommand = new StartCommand();
        // Insert the Start Command
        session.insert(startCommand);
        // Fire all rules
        session.fireAllRules();
    }

    public static Object getLatestOutput() {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
     // GET all objs
        List<Object> all = new ArrayList<>(session.getObjects());

        List<Object> outputs = session.getObjects()
                .stream()
                .filter(obj -> obj instanceof Question || obj instanceof Suggestion)
                .sorted(Comparator.comparingLong(obj -> {
                    if (obj instanceof Question) {
                        return ((Question) obj).getTimestamp();
                    } else {
                        return ((Suggestion) obj).getTimestamp();
                    }
                }))
                .collect(Collectors.toList());

        return outputs.isEmpty() ? null : outputs.get(outputs.size() - 1);
    }

    public static Object handleInput(Object input) {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
        // Insert the input
        session.insert(input);
        // Fire all rules
        session.fireAllRules();
        LOGGER.info("Input added to Drools Working Memory: {}", input);

        // Try to get the conclusion
        Conclusion conclusion = getConclusion();
        if (conclusion != null) {
            conclusion.type = "conclusao";
            LOGGER.info("Conclusion found: {}", conclusion);
            return conclusion;
        }

        // Return the latest question
        return getLatestOutput();
    }

    private static Conclusion getConclusion() {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
        // Get the conclusion
        return (Conclusion) session.getObjects(new ClassObjectFilter(Conclusion.class)).stream().findFirst().orElse(null);
    }


    public static String getExplanation() {
        // Get the listener
        RuleExecutionListener listener = DroolsSingleton.getInstance().getRuleExecutionListener();

        // Get the last rule fired
        Rule lastRule = listener.getLastRuleFired();

        if (lastRule != null) {
            String explanation = (String) lastRule.getMetaData().get("explanation");

            if (explanation != null) {
                return explanation;
            }
        }

        // TODO: Change this message later on (alinhar com o Prolog)
        return DEFAULT_EXPLANATION;

    }
}
