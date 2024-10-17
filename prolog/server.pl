% Load
:- [inference_engine].

% Libraries
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_unix_daemon)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_open)).
:- use_module(library(http/http_client)).
:- use_module(library(http/http_cors)).

% JSON Libraries
:- use_module(library(http/json_convert)).
:- use_module(library(http/json)).
:- use_module(library(http/http_json)).

% Cors
:- set_setting(http:cors,[*]).

% Server fact
:- dynamic server/1.

% Routes
:- http_handler('/api/v1/RAIP/Start',inicio,[]).

:- http_handler('/api/v1/RAIP/DiagnoseAndSolve',diagnosticar_resolver,[]).

% Handlers
inicio(Request) :-
        http_parameters(Request,
                        []),

        ( apresentar_problemas(Texto,Opcoes,Explicacao)
        ->  term_string(Texto,TextoString),
            term_string(Explicacao,ExplicacaoString),
            prolog_string_list_to_json(Opcoes,OpcoesJSON),

            % Deal with CORS
            format('Access-Control-Allow-Origin: *~n'),

            % Send the response in JSON format
            format('Content-type: application/json~n~n'),
            format('{"text": ~w, "options": ~w, "explanation": ~w}',[TextoString,OpcoesJSON,ExplicacaoString])
        ; % Error
            error_handler('Inference failed for presenting problems')
        ).

diagnosticar_resolver(Request) :-
        http_parameters(Request,
                        [ answer(RespostaURL, [])
                        ]),
            
        term_string(Resposta, RespostaURL),

        (   diagnosticar_resolver_problema(Resposta,Tipo,Texto,Opcoes,Explicacao)
        ->  term_string(Tipo,TipoString),
            term_string(Texto,TextoString),
            term_string(Explicacao,ExplicacaoString),
            prolog_string_list_to_json(Opcoes,OpcoesJSON),

            % Deal with CORS
            format('Access-Control-Allow-Origin: *~n'),

            % Send the response in JSON format
            format('Content-type: application/json~n~n'),
            format('{"type": ~w, "text": ~w, "options": ~w, "explanation": ~w}',[TipoString,TextoString,OpcoesJSON,ExplicacaoString])
        ; % Error
            error_handler('Inference failed for diagnosing and solving')
        ).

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
    http_stop_server(Port,[]).

prolog_string_list_to_json(List,JSON) :-
    atom_json_term(JSON,List,[]).

error_handler(Mensagem) :-
    format('Access-Control-Allow-Origin: *~n'),
    format('Status: 400 Bad Request~n'),
    format('Content-type: application/json~n~n'),
    format('{"code": 400, "message": "~w"}', [Mensagem]).