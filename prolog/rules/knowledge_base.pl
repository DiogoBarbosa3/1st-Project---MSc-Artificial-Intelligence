% Ficheiros auxiliares
:- [scanner].
:- [funcionario_venda].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, ["Scanner não lê artigo", "Scanner não funciona"]).
opcoes_resposta(2, ["Sim", "Não"]).

% facto(Numero, Pergunta/Conclusao)
facto(1, pergunta("Qual é o problema?", 1)).