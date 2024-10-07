% Load the main.pl file
:- ['inference_engine.pl'].


% Libraries
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
% :- use_module(library(http/http_unix_daemon)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_open)).
:- use_module(library(http/http_client)).
:- use_module(library(http/http_cors)).


% JSON Libraries
:- use_module(library(http/json_convert)).
:- use_module(library(http/json)).
:- use_module(library(http/http_json)).


%Cors
:- set_setting(http:cors, [*]).

% Server fact
:- dynamic server/1.


% Routes
:- http_handler('/api/v1/RAIP/KnownProblems', disponibilizar_problemas, []).

:- http_handler('/api/v1/RAIP/Start', inicio, []).

:- http_handler('/api/v1/RAIP/Next', proximo, []).

% Handlers
disponibilizar_problemas(Request) :-
        http_parameters(Request,
                        []),

            listar_problemas(Problemas),

            prolog_list_to_json(Problemas, ProblemasJSON),

            % Send the response in JSON format
            format('Content-type: application/json~n~n'),
            format('{"problems": ~w}', [ProblemasJSON]).

inicio(Request) :-
        http_parameters(Request,
                        [ problema(ProblemaURL, [])
                        ]),
            
            term_string(Problema, ProblemaURL),

            iniciar_resolucao_tema(Problema, PrimeiroPasso),

            % Send the response in JSON format
            format('Content-type: application/json~n~n'),
            format('{"first_step": ~w}', [PrimeiroPasso]).

proximo(Request) :-
        http_parameters(Request,
                    [ numeroTema(NumeroTemaURL, []),
                        resposta(RespostaURL, [])
                    ]),

        term_string(NumeroTema, NumeroTemaURL),
        term_string(Resposta, RespostaURL),

        inferir_sobre_tema(NumeroTema, Resposta, ProximoPasso),

        % Send the response in JSON format
        format('Content-type: application/json~n~n'),
        format('{"next_step": ~w}', [ProximoPasso]).

% Error handler
handle_error(E) :-
    format('Status: 400 Bad Request~n'),
    format('Content-type: application/json~n~n'),
    format('{"error": "~w"}', [E]).

% Start the server at port: Port
server(Port) :-
    http_server(http_dispatch, 
        [ port(Port),
            workers(16)
        ]),
    assert(server(Port)).

% Stop the server
stop_server(Port) :-
    retract(server(Port)),
    http_stop_server(Port, []).

% Utils
handle_http_error(error(existence_error(url, URL), _Context)) :-
  format('Custom error message: Resource with the following URL does not exist: ~w', [URL]),
  nl,!.

prolog_list_to_json(List, JSON) :-
    maplist(term_string, List, StringList),
    atom_json_term(JSON, StringList, []).