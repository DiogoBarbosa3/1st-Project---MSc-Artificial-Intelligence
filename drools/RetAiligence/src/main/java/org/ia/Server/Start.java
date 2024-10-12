package org.ia.Server;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

public class Start implements HttpHandler {

    private List<String> listOfQuestions;
    private StringBuilder json;

    public Start() {
        this.listOfQuestions = new ArrayList<String>();
        this.json = new StringBuilder();
    }

    @Override
    public void handle(HttpExchange exchange) throws IOException {

        if ("GET".equals(exchange.getRequestMethod())) {
            listOfQuestions.add("Problema com a impressora ?");
            listOfQuestions.add("Preço da loja diferente do que o sistema ?");
            listOfQuestions.add("Problema com o scanner?");

            json.append("{ ");
            json.append("\"text\" : \"Qual é o problema?\", ");
            json.append("\"options\" : [");

            for (int i = 0; i < listOfQuestions.size(); i++) {
                json.append("\"").append(listOfQuestions.get(i)).append("\"");

                if (i < listOfQuestions.size() - 1) {
                    json.append(", ");
                }
            }
            json.append("] }");


            exchange.getResponseHeaders().add("Content-Type", "application/json");
            exchange.sendResponseHeaders(200, json.toString().getBytes(StandardCharsets.UTF_8).length);

            OutputStream os = exchange.getResponseBody();
            os.write(json.toString().getBytes(StandardCharsets.UTF_8));
            os.close();
        }else {
            exchange.sendResponseHeaders(405, -1);
        }
    }
}
