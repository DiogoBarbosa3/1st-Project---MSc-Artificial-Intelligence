package org.ia.server.controllers;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import org.ia.server.ServerUtils;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import static org.ia.server.ServerUtils.GET_METHOD;

public class StartController implements HttpHandler {

    private final List<String> listOfQuestions;
    private StringBuilder json;

    public StartController() {
        this.listOfQuestions = new ArrayList<String>();
        this.json = new StringBuilder();
    }

    @Override
    public void handle(HttpExchange exchange) throws IOException {
        // Get the request method
        String requestMethod = exchange.getRequestMethod();

        // Switch the request method
        if (requestMethod.equals(GET_METHOD)) {
            handleGet(exchange);
        } else {
            ServerUtils.sendHttpResponse(exchange, 405, "Method Not Allowed");
        }
    }

    private void handleGet(HttpExchange exchange) throws IOException {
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

        // Send the response
        ServerUtils.sendHttpResponse(exchange, 200, json.toString());
    }
}
