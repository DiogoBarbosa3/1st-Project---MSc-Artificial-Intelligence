% Carregar
:- ['scanner.pl'].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, ["Scanner esta avariado", "Impressora esta avariada"]).
opcoes_resposta(2, ["sim", "nao"]).

% facto(Numero, Pergunta/Conclusao)
facto(1, pergunta("Qual e o problema?", 1)).
