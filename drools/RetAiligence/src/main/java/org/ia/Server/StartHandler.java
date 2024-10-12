package org.ia.Server;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import static org.ia.Server.ServerUtils.GET_METHOD;
import static org.ia.Server.ServerUtils.POST_METHOD;

public class StartHandler implements HttpHandler {

    private final List<String> listOfQuestions;
    private StringBuilder json;

    public StartHandler() {
        this.listOfQuestions = new ArrayList<String>();
        this.json = new StringBuilder();
    }

    @Override
    public void handle(HttpExchange exchange) throws IOException {
        // Get the request method
        String requestMethod = exchange.getRequestMethod();

        // Switch the request method
        switch (requestMethod) {
            case GET_METHOD:
                handleGet(exchange);
                break;
            case POST_METHOD:
                handlePost(exchange);
                break;
            default:
                ServerUtils.sendHttpResponse(exchange, 405, "Method Not Allowed");
                break;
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

    private void handlePost(HttpExchange exchange) throws IOException {
        // Send the response
        ServerUtils.sendHttpResponse(exchange, 200, "POST request received");
    }
}
