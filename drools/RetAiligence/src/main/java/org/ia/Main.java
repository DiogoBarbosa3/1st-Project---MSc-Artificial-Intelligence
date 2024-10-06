package org.ia;

import org.ia.model.Question;
import org.ia.model.Solution;
import org.kie.api.KieServices;
import org.kie.api.runtime.KieContainer;
import org.kie.api.runtime.KieSession;
import org.kie.api.runtime.rule.LiveQuery;
import org.kie.api.runtime.rule.Row;
import org.kie.api.runtime.rule.ViewChangedEventListener;

public class Main {

    public static KieSession ks;
    public static TrackingAgendaEventListener agendaEventListener;

    private static void startUpEngine(){

        Question q = new Question("Question", false);

        KieServices ks = KieServices.Factory.get();
        KieContainer kContainer = ks.getKieClasspathContainer();
        final KieSession kSession = kContainer.newKieSession("ksession-rules");

        kSession.insert(q);


        Main.ks = kSession;
        Main.agendaEventListener = new TrackingAgendaEventListener();
        Main.agendaEventListener.addLhs(q);
        kSession.addEventListener(agendaEventListener);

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

        LiveQuery query = kSession.openLiveQuery("Solutions",null, listener);

        kSession.fireAllRules();
        query.close();
    }

    public static void main(String[] args) {
        startUpEngine();
    }
}
