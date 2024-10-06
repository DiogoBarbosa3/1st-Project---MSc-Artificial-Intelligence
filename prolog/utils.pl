% Clear dinamic factos
reset :- retractall(facto(_,_,_)),retractall(ultimo_facto(_)),retractall(justifica(_,_,_)),consult('knowledge_base.pl').

% Visualização da base de factos
mostra_factos(NumeroTema) :- findall(N, facto(NumeroTema,N, _), LFactos), escreve_factos(NumeroTema,LFactos).
escreve_factos(NumeroTema,[I|R]):-facto(NumeroTema,I,F), write('O facto n° '),write(I),write(' -> '),write(F),nl, escreve_factos(NumeroTema,R).
escreve_factos(_,[]).

% Determina o maior valor numa lista
maior_valor_lista([H|T], Max) :- maior_valor_lista(T, H, Max).

maior_valor_lista([], Max, Max).
maior_valor_lista([H|T], MaxAtual, Max) :-
    (H > MaxAtual -> MaxAtual1 = H ; MaxAtual1 = MaxAtual),
    maior_valor_lista(T, MaxAtual1, Max).