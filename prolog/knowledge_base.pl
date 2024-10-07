regra 1
    se [pergunta("Impressora foi reiniciada?") e resposta("Impressora foi reiniciada?",sim)]
    entao [cria_facto(pergunta("Cabos ligados corretamente?"))].

regra 2
    se [pergunta("Impressora foi reiniciada?") e resposta("Impressora foi reiniciada?",nao)]
    entao [cria_facto(pergunta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?"))].

% Se pergunta cabos ligados corretamente e resposta nao, então pergunta ligar cabos corretamente resolveu?
regra 3
    se [pergunta("Cabos ligados corretamente?") e resposta("Cabos ligados corretamente?",nao)]
    entao [cria_facto(pergunta("Ligar cabos corretamente. Resolveu?"))].

% Se pergunta cabos ligados corretamente e resposta sim, então perguntar Som anomalo ao picar artigos?
regra 4
    se [pergunta("Cabos ligados corretamente?") e resposta("Cabos ligados corretamente?",sim)]
    entao [cria_facto(pergunta("Som anomalo ao picar artigos?"))].

% Se pergunta som anomalo ao picar artigos e resposta sim, então perguntar Reiniciar impressora novamente resolveu?
regra 5
    se [pergunta("Som anomalo ao picar artigos?") e resposta("Som anomalo ao picar artigos?",sim)]
    entao [cria_facto(pergunta("Reiniciar impressora novamente. Resolveu?"))].

% Se pergunta som anomalo ao picar artigos e resposta nao, então reconfigurar o scanner segundo o manual, resolveu?
regra 6
    se [pergunta("Som anomalo ao picar artigos?") e resposta("Som anomalo ao picar artigos?",nao)]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?"))].

% Se reiniciar impressora novamente resolveu, então caso resolvido
regra 7
    se [pergunta("Reiniciar impressora novamente. Resolveu?") e resposta("Reiniciar impressora novamente. Resolveu?",sim)]
    entao [cria_facto(conclusao(1, "Caso resolvido"))].

% Se reiniciar impressora novamente não resolveu, então reconfigurar o scanner segundo o manual, resolveu?
regra 8
    se [pergunta("Reiniciar impressora novamente. Resolveu?") e resposta("Reiniciar impressora novamente. Resolveu?",nao)]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?"))].

% Se reconfigurar o scanner segundo o manual resolveu, então caso resolvido
regra 9
    se [pergunta("Reconfigurar o scanner segundo o manual. Resolveu?") e resposta("Reconfigurar o scanner segundo o manual. Resolveu?",sim)]
    entao [cria_facto(conclusao(1, "Caso resolvido"))].

% Se reconfigurar o scanner segundo o manual não resolveu, então remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual, resolveu?
regra 10
    se [pergunta("Reconfigurar o scanner segundo o manual. Resolveu?") e resposta("Reconfigurar o scanner segundo o manual. Resolveu?",nao)]
    entao [cria_facto(pergunta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?"))].

% Se remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual resolveu, então caso resolvido
regra 11
    se [pergunta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?") e resposta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?",sim)]
    entao [cria_facto(conclusao(1, "Caso resolvido"))].

% Se remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual não resolveu, então entrar em contacto com a equipa de peritos
regra 12
    se [pergunta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?") e resposta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?",nao)]
    entao [cria_facto(conclusao(1, "Entrar em contacto com a equipa de peritos"))].

regra 13
    se [pergunta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?") e resposta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?",sim)]
    entao [cria_facto(conclusao(1, "Caso resolvido"))].

regra 14
    se [pergunta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?") e resposta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?",nao)]
    entao [cria_facto(pergunta("Ligar cabos corretamente. Resolveu?"))].

regra 15
    se [pergunta("Ligar cabos corretamente. Resolveu?") e resposta("Ligar cabos corretamente. Resolveu?",sim)]
    entao [cria_facto(conclusao(1, "Caso resolvido"))].

% Se ligar cabos corretamente não resolveu, então perguntar se som anomalo ao picar artigos
regra 16
    se [pergunta("Ligar cabos corretamente. Resolveu?") e resposta("Ligar cabos corretamente. Resolveu?",nao)]
    entao [cria_facto(pergunta("Som anomalo ao picar artigos?"))].

% problema(Problema, NumeroTema)
problema("Impressora estragada", 1).
problema("Impressora arruinada", 2).

% tema(NumeroTema, DescricaoTema)
tema(1, "Impressora").

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, ["sim", "não"]).

% facto(NumeroTema, Numero, Pergunta/Conclusao)
facto(1, 1, pergunta("Impressora foi reiniciada?")).
