:-op(220,xfx,entao).
:-op(35,xfy,se).
:-op(240,fx,regra).
:-op(600,xfy,e).

:-dynamic justifica/3.

% Predicado para pedir input ao utilizador
req_input(pergunta(Q)) :-
    write(Q), write(' (sim/nao): '),
    read(Input),
    cria_facto(resposta(Q,Input),_,_).

% Carregamento da Base de Conhecimento
cbc:-
    clear,consult('regras2.pl'),am.

% Arranque do Motor de Inferência
am :- 
    repeat,  % Loop até atingir um estado final
    (ultimo_facto(L), facto(L, pergunta(Q)) ->  % Verifica se o último facto é uma pergunta
        req_input(pergunta(Q)),  % Pede input ao utilizador
        facto(L, FP),  % Obtém o facto associado à pergunta
        regra ID se LHS entao RHS,  % Procura uma regra aplicável
        facto_dispara_regra(L, FP, ID, LHS, RHS),  % Dispara a regra
        fail  % Continua o loop para inferir a próxima pergunta
    ;
        write('Conclusão: '),  % Notificação de conclusão
        ultimo_facto(L), facto(L, conclusao(_, C)), write(C), nl,!  % Mostra a conclusão
    ).


% Verificar se o LHS da regra tem sucesso
facto_dispara_regra(N,Facto,ID,LHS,RHS):-
	facto_esta_numa_condicao(Facto,LHS),
	verifica_condicoes(LHS,LFactos),
	member(N,LFactos),
	concluir(RHS,ID,LFactos),
	!.

res_dispara_regra(_,_,_,_,_):-write('Nao foi possivel inferir nada'),nl.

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

avalia(N,P):-   P=..[Functor,Entidade,Operando,Valor],
        P1=..[Functor,Entidade,Valor1],
        facto(N,P1),
        compara(Valor1,Operando,Valor).

compara(V1,==,V):- V1==V.
compara(V1,\==,V):- V1\==V.
compara(V1,>,V):-V1>V.
compara(V1,<,V):-V1<V.
compara(V1,>=,V):-V1>=V.
compara(V1,=<,V):-V1=<V.

% Aplicar o RHS da regra que foi disparada com sucesso
concluir([cria_facto(F)|Y],ID,LFactos):- !, cria_facto(F,ID,LFactos), concluir(Y,ID,LFactos).
concluir([],_,_):-!.

cria_facto(F,_,_):- facto(_,F),!.
cria_facto(F,ID,LFactos):- retract(ultimo_facto(N1)),
     N is N1+1,
    asserta(ultimo_facto(N)),
    asserta(justifica(N,ID,LFactos)),
    asserta(facto(N,F)),!.

% Visualização da base de factos
mostra_factos:- findall(N, facto(N, _), LFactos), escreve_factos(LFactos).
escreve_factos([I|R]):-facto(I,F), write('O facto n° '),write(I),write(' -> '),write(F),nl, escreve_factos(R).
escreve_factos([]).

% Clear dinamic factos
clear:- retractall(facto(_,_)), retractall(ultimo_facto(_)), retractall(justifica(_,_,_)).
