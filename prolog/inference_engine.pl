:- op(220,xfx,entao).
:- op(35,xfy,se).
:- op(240,fx,regra).
:- op(600,xfy,e).

:- dynamic justifica/3, facto/2, ultimo_facto/1.

:- multifile regra/1, opcoes_resposta/2, explicacao_porque/2.

:- [rules/knowledge_base].
:- [utils].

% Obter a 1ª questão (Seleção de Problema)
apresentar_problemas(Texto,Opcoes) :-
    reset,
    facto(1,FactoInicial),
    obter_informacao_facto(FactoInicial,_,Texto,Opcoes,_),
    criar_ultimo_facto.

% Obter a próxima questão ou conclusão
diagnosticar_resolver_problema(sugestao_ack(S),Tipo,Texto,Opcoes,Explicacao) :-
    cria_facto(sugestao_ack(S),_,_),
    processar_acao(sugestao_ack(S),Tipo,Texto,Opcoes,Explicacao).

% Obter a próxima questão ou conclusão
diagnosticar_resolver_problema(resposta(Q,A),Tipo,Texto,Opcoes,Explicacao) :-
    cria_facto(resposta(Q,A),_,_),
    processar_acao(resposta(Q,A),Tipo,Texto,Opcoes,Explicacao).

% Processar ação (pode ser uma resposta ou sugestão)
processar_acao(Acao,Tipo,Texto,Opcoes,Explicacao) :-
    regra ID se LHS entao RHS,
    dispara_regra(Acao,ID,LHS,RHS),
    ultimo_facto(N),
    facto(N,ProximoPasso),
    obter_informacao_facto(ProximoPasso,Tipo,Texto,Opcoes,Explicacao),
    !.

% Criar facto do tipo ultimo_facto_tema
criar_ultimo_facto :-
    findall(N, facto(N, _),ListaNumeros),
    maior_valor_lista(ListaNumeros,Max),
    retractall(ultimo_facto(_)),
    asserta(ultimo_facto(Max)).

% Obter o próximo passo para um dado tema e resposta
obter_informacao_facto(Passo,Tipo,Texto,Opcoes,Explicacao) :-
    (Passo = pergunta(Texto,NumeroOpcao,NumeroExplicacao) ->
        Tipo = "pergunta",
        opcoes_resposta(NumeroOpcao,Opcoes),
        explicacao_porque(NumeroExplicacao,Explicacao)
    ; Passo = conclusao(Texto) ->
        Tipo = "conclusao",
        Opcoes = [], % Não há opções para uma conclusão
        Explicacao = ""
    ; Passo = sugestao(Texto,NumeroExplicacao) ->
        Tipo = "sugestao",
        Opcoes = [],
        explicacao_porque(NumeroExplicacao,Explicacao)). % Não há opções para uma sugestao

dispara_regra(Facto,ID,LHS,RHS) :-
    facto_esta_numa_condicao(Facto,LHS),
    verifica_condicoes(LHS,LFactos),
    concluir(RHS,ID,LFactos),
    !.

facto_esta_numa_condicao(F,[F  e _]).
facto_esta_numa_condicao(F,[avalia(F1)  e _]):- F=..[X,X1|_],F1=..[X,X1|_].
facto_esta_numa_condicao(F,[_ e Fs]):- facto_esta_numa_condicao(F,[Fs]).
facto_esta_numa_condicao(F,[F]).
facto_esta_numa_condicao(F,[avalia(F1)]):-F=..[X,X1|_],F1=..[X,X1|_].

verifica_condicoes([X e Y],[N|LF]):-
    facto(N,X),!,
    verifica_condicoes([Y],LF).

verifica_condicoes([avalia(X) e Y],[N|LF]):-
    avalia(N,X),!,
    verifica_condicoes([Y],LF).

verifica_condicoes([X],[N]):- 
    facto(N,X),!.

verifica_condicoes([avalia(X)],[N]):- avalia(N,X).

avalia(N,P):- 
    P=..[Functor,Entidade,Operando,Valor],
    P1=..[Functor,Entidade,Valor1],
    facto(N,P1),
    compara(Valor1,Operando,Valor).

compara(V1,==,V):- V1==V.
compara(V1,\==,V):- V1\==V.
compara(V1,>,V):- V1>V.
compara(V1,<,V):- V1<V.
compara(V1,>=,V):- V1>=V.
compara(V1,=<,V):- V1=<V.

% Aplicar o RHS da regra que foi disparada com sucesso
concluir([cria_facto(F)|Y],ID,LFactos):- !, cria_facto(F,ID,LFactos), concluir(Y,ID,LFactos).
concluir([],_,_):-!.

cria_facto(F,_,_):- facto(_,F),!.
cria_facto(F,ID,LFactos):- retract(ultimo_facto(N1)),
    N is N1+1,
    asserta(ultimo_facto(N)),
    asserta(justifica(N,ID,LFactos)),
    asserta(facto(N,F)),!.
