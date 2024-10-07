% Carregar
:- ['scanner.pl'].

% problema(Problema, NumeroTema)
problema("Impressora estragada", 1).
problema("Impressora arruinada", 2).

% tema(NumeroTema, DescricaoTema)
tema(1, "Impressora").

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, ["problema com o scanner", nao]).

% facto(NumeroTema, Numero, Pergunta/Conclusao)
facto(1, 1, pergunta("Selecione o problema:", 1)).
