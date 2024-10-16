package org.ia.server;

import org.drools.core.ClassObjectFilter;
import org.ia.model.Conclusion;
import org.ia.model.Question;
import org.ia.model.Response;
import org.ia.model.StartCommand;
import org.kie.api.definition.rule.Rule;
import org.kie.api.runtime.KieSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class DroolsUtils {

    private static final Logger LOGGER = LoggerFactory.getLogger(DroolsUtils.class);

    public static void triggerStart() {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
        // Create the Start Command
        StartCommand startCommand = new StartCommand();
        // Insert the Start Command
        session.insert(startCommand);
        // Fire all rules
        session.fireAllRules();
    }

    public static Question getLatestQuestion() {
        KieSession session = DroolsSingleton.getInstance().getKieSession();

        List<Question> questions = session.getObjects(new ClassObjectFilter(Question.class))
                .stream()
                .map(Question.class::cast)
                .sorted(Comparator.comparingLong(Question::getTimestamp))
                .collect(Collectors.toList());

        return questions.isEmpty() ? null : questions.get(questions.size() - 1);
    }

    public static Object handleResponseInput(Response response) {
        KieSession session = DroolsSingleton.getInstance().getKieSession();
        // Insert the response
        session.insert(response);
        // Fire all rules
        session.fireAllRules();
        LOGGER.info("Response added to Drools Working Memory: {}", response);

        // Try to get the conclusion
        Conclusion conclusion = getConclusion();
        if (conclusion != null) {
            conclusion.type = "conclusao";
            LOGGER.info("Conclusion found: {}", conclusion);
            return conclusion;
        }

        // Return the latest question
        return getLatestQuestion();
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
        return "A pergunta foi feita para avançar o diagnóstico. Verifique o próximo passo recomendado.";

    }
}
