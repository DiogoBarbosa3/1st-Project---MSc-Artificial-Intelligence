:- op(220,xfx,entao).
:- op(35,xfy,se).
:- op(240,fx,regra).
:- op(600,xfy,e).

:- dynamic justifica/3, facto/3, ultimo_facto/1, tema/2, problema/2, opcoes_resposta/2.

% Carregar
:- ['knowledge_base.pl'].
:- ['utils.pl'].

% Listar problemas disponíveis
listar_problemas(Problemas) :-
    findall(M, problema(M, _), Problemas).

% Obter a 1ª questão para um dado problema
iniciar_resolucao_problema(Problema, Tipo, NumeroTema, Texto, Opcoes) :-
    % Limpar dados referentes à execução anterior
    reset,
    problema(Problema, NumeroTema),
    facto(NumeroTema, _, PrimeiroPasso),
    obter_tipo_texto_opcoes(PrimeiroPasso,Tipo,Texto,Opcoes),
    criar_ultimo_facto.

% Criar facto do tipo ultimo_facto_tema
criar_ultimo_facto :-
    findall(N, facto(_, N, _), ListaNumeros),
    maior_valor_lista(ListaNumeros, Max),
    retractall(ultimo_facto(_)),
    asserta(ultimo_facto(Max)).

% Predicado de Inferência Passo-a-Passo
inferir_sobre_tema(resposta(Q, A), Tipo, NumeroTema, Texto, Opcoes) :-
    cria_facto(NumeroTema,resposta(Q, A),_,_),
    regra ID se LHS entao RHS,
    dispara_regra(NumeroTema,resposta(Q,A),ID,LHS,RHS),
    ultimo_facto(N),
    facto(NumeroTema,N,ProximoPasso),
    obter_tipo_texto_opcoes(ProximoPasso,Tipo,Texto,Opcoes),
    !.

% Obter o próximo passo para um dado tema e resposta
obter_tipo_texto_opcoes(Passo,Tipo,Texto,Opcoes) :-
    (Passo = pergunta(Texto, NumeroOpcao) ->
        Tipo = "pergunta",
        opcoes_resposta(NumeroOpcao, Opcoes)
    ; Passo = conclusao(Texto) ->
        Tipo = "conclusao",
        Opcoes = []). % Não há opções para uma conclusão

dispara_regra(NumeroTema,Facto,ID,LHS,RHS) :-
    facto_esta_numa_condicao(Facto,LHS),
    verifica_condicoes(LHS,LFactos),
    concluir(NumeroTema,RHS,ID,LFactos),
    !.

res_dispara_regra(_,_,_,_,_) :- write('Nao foi possivel inferir nada'),nl.

facto_esta_numa_condicao(F,[F  e _]).
facto_esta_numa_condicao(F,[avalia(F1)  e _]):- F=..[X,X1|_],F1=..[X,X1|_].
facto_esta_numa_condicao(F,[_ e Fs]):- facto_esta_numa_condicao(F,[Fs]).
facto_esta_numa_condicao(F,[F]).
facto_esta_numa_condicao(F,[avalia(F1)]):-F=..[X,X1|_],F1=..[X,X1|_].

verifica_condicoes([X e Y],[N|LF]):-
    facto(_,N,X),!,
    verifica_condicoes([Y],LF).

verifica_condicoes([avalia(X) e Y],[N|LF]):-
    avalia(N,X),!,
    verifica_condicoes([Y],LF).

verifica_condicoes([X],[N]):- 
    facto(_,N,X),!.

verifica_condicoes([avalia(X)],[N]):- avalia(N,X).

avalia(N,P):- 
    P=..[Functor,Entidade,Operando,Valor],
    P1=..[Functor,Entidade,Valor1],
    facto(_,N,P1),
    compara(Valor1,Operando,Valor).

compara(V1,==,V):- V1==V.
compara(V1,\==,V):- V1\==V.
compara(V1,>,V):- V1>V.
compara(V1,<,V):- V1<V.
compara(V1,>=,V):- V1>=V.
compara(V1,=<,V):- V1=<V.

% Aplicar o RHS da regra que foi disparada com sucesso
concluir(NumeroTema,[cria_facto(F)|Y],ID,LFactos):- !, cria_facto(NumeroTema,F,ID,LFactos), concluir(NumeroTema,Y,ID,LFactos).
concluir(_,[],_,_):-!.

cria_facto(NumeroTema,F,_,_):- facto(NumeroTema,_,F),!.
cria_facto(NumeroTema,F,ID,LFactos):- retract(ultimo_facto(N1)),
    N is N1+1,
    asserta(ultimo_facto(N)),
    asserta(justifica(N,ID,LFactos)),
    asserta(facto(NumeroTema,N,F)),!.
