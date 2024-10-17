% Clear dinamic factos
reset :- retractall(facto(_,_)),retractall(ultimo_facto(_)),retractall(justifica(_,_,_)),consult(rules/knowledge_base).

% Visualização da base de factos
mostra_factos :- findall(N, facto(N, _), LFactos), escreve_factos(LFactos).
escreve_factos([I|R]):-facto(I,F), write('O facto n° '),write(I),write(' -> '),write(F),nl, escreve_factos(R).
escreve_factos([]).

% Determina o maior valor numa lista
maior_valor_lista([H|T], Max) :- maior_valor_lista(T, H, Max).

maior_valor_lista([], Max, Max).
maior_valor_lista([H|T], MaxAtual, Max) :-
    (H > MaxAtual -> MaxAtual1 = H ; MaxAtual1 = MaxAtual),
    maior_valor_lista(T, MaxAtual1, Max).