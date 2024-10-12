package org.ia.server.controllers;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import org.ia.TrackingAgendaEventListener;
import org.ia.model.NextQuestion;
import org.ia.model.Question;
import org.ia.model.Solution;
import org.kie.api.KieServices;
import org.kie.api.event.rule.AgendaEventListener;
import org.kie.api.runtime.KieContainer;
import org.kie.api.runtime.KieSession;
import org.kie.api.runtime.rule.LiveQuery;
import org.kie.api.runtime.rule.Row;
import org.kie.api.runtime.rule.ViewChangedEventListener;

import java.io.IOException;
import java.io.OutputStream;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;


public class DiagnoseAndSolveController implements HttpHandler {

    public static KieSession ks;
    public static TrackingAgendaEventListener agendaEventListener;

    private OutputStream os;

    private NextQuestion nextQuestion;

    // Convert link to important data
    private Map<String, String> queryToMap(String query) {
        Map<String, String> result = new HashMap<>();
        if (query != null) {
            for (String param : query.split("&")) {
                String[] entry = param.split("=");
                if (entry.length > 1) {
                    result.put(entry[0], entry[1]);
                } else {
                    result.put(entry[0], "");
                }
            }
        }
        return result;
    }


    @Override
    public void handle(HttpExchange exchange) throws IOException {

        if ("POST".equals(exchange.getRequestMethod())) {

            String requestUri = exchange.getRequestURI().getQuery();
            Map<String, String> queryParams = queryToMap(requestUri);

            // extract values of question and awnser
            Set<String> quest =  queryParams.keySet();
            Collection<String> awnser = queryParams.values();

            Question question = new Question(quest.toString(), awnser.toString());

            KieServices ks = KieServices.Factory.get();
            KieContainer kContainer = ks.getKieClasspathContainer();
            final KieSession kSession = kContainer.newKieSession("ksession-rules");

            kSession.insert(question);

            DiagnoseAndSolveController.ks = kSession;
            DiagnoseAndSolveController.agendaEventListener = new TrackingAgendaEventListener();
            DiagnoseAndSolveController.agendaEventListener.addLhs(question);

            kSession.addEventListener((AgendaEventListener) agendaEventListener);

            // Case Find Solution
            ViewChangedEventListener solutionListener = new ViewChangedEventListener() {
                @Override
                public void rowInserted(Row row) {
                    Solution solution = (Solution) row.get("$solution");

                    StringBuilder json = new StringBuilder();

                    //Build json to send
                    json.append("{");
                    json.append("\"type\": \"").append("solucao").append("\",");
                    json.append("\"text\": \"").append(solution.getDescription()).append("\",");
                    json.append("\"options\": ");
                    json.append("[]");
                    json.append("}");

                    try {
                        exchange.sendResponseHeaders(200, json.toString().getBytes().length);
                        os = exchange.getResponseBody();
                        os.write(json.toString().getBytes());
                        os.close();
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }


                    kSession.halt();
                }

                @Override
                public void rowDeleted(Row row) {

                }

                @Override
                public void rowUpdated(Row row) {

                }
            };

            // Case Find next question
            ViewChangedEventListener nextQuestionListener = new ViewChangedEventListener() {
                @Override
                public void rowInserted(Row row) {
                    nextQuestion = (NextQuestion) row.get("$nextQuestion");
                    StringBuilder json = new StringBuilder();

                    //Build json to send
                    json.append("{");
                    json.append("\"type\": \"").append("pergunta").append("\",");
                    json.append("\"text\": \"").append(nextQuestion.getQuest()).append("\",");
                    json.append("\"options\": ");
                    json.append("[");

                    for (int i=0; i < nextQuestion.getOptions().size(); i++) {

                        if (i == nextQuestion.getOptions().size() - 1) {
                            json.append("\"").append(nextQuestion.getOptions().get(i)).append("\"");
                        }
                        json.append("\"").append(nextQuestion.getOptions().get(i)).append("\"").append("\",");
                    }
                    json.append("]");
                    json.append("}");

                    //Send next question into body
                    try {
                        exchange.sendResponseHeaders(200, json.toString().getBytes().length);
                        os = exchange.getResponseBody();
                        os.write(json.toString().getBytes());
                        os.close();
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }

                    kSession.halt();

                }

                @Override
                public void rowDeleted(Row row) {

                }

                @Override
                public void rowUpdated(Row row) {

                }
            };

            LiveQuery query = kSession.openLiveQuery("Solutions",null, solutionListener);
            LiveQuery nextQuestionQuery = kSession.openLiveQuery("NextQuestion",null, nextQuestionListener);

            // shot all rules
            kSession.fireAllRules();

            query.close();
            nextQuestionQuery.close();

        }
    }
}
