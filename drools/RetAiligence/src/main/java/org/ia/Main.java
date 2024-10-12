package org.ia;

import org.ia.Server.EndPointServer;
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

public class Main {

    //public static KieSession ks;
    //public static TrackingAgendaEventListener agendaEventListener;
    private static EndPointServer server = new EndPointServer();

    private static void startUpServer() throws IOException {
        System.out.println("Starting up engine");
        server.start();

        //Question q = new Question("Question", true);
        /*
        KieServices ks = KieServices.Factory.get();
        KieContainer kContainer = ks.getKieClasspathContainer();
        final KieSession kSession = kContainer.newKieSession("ksession-rules");

        //kSession.insert(q);


        Main.ks = kSession;
        Main.agendaEventListener = new TrackingAgendaEventListener();
        //Main.agendaEventListener.addLhs(q);
        kSession.addEventListener((AgendaEventListener) agendaEventListener);

        ViewChangedEventListener listener = new ViewChangedEventListener() {

            @Override
            public void rowInserted(Row row) {
                Solution solution = (Solution) row.get("$solution");
                System.out.println(">>>" + solution.toString());

                kSession.halt();
            }

            @Override
            public void rowDeleted(Row row) {

            }

            @Override
            public void rowUpdated(Row row) {

            }
        };

        ViewChangedEventListener nextQuestionListener = new ViewChangedEventListener() {

            @Override
            public void rowInserted(Row row) {
                NextQuestion nextQuestion = (NextQuestion) row.get("$nextQuestion");

                System.out.println(">>>" + nextQuestion.toString());

                kSession.halt();
            }

            @Override
            public void rowDeleted(Row row) {

            }

            @Override
            public void rowUpdated(Row row) {

            }
        };

        LiveQuery query = kSession.openLiveQuery("Solutions",null, listener);
        LiveQuery nextQuestionQuery = kSession.openLiveQuery("NextQuestion",null, nextQuestionListener);


        kSession.fireAllRules();

        query.close();
        nextQuestionQuery.close();
        */

    }

    public static void main(String[] args) {
        try {
            startUpServer();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
