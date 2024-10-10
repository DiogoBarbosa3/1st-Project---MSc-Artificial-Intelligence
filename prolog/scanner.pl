regra s0
    se [resposta("Qual e o problema?","Scanner esta avariado")]
    entao [cria_facto(pergunta("Impressora foi reiniciada?", 2))].

regra s1
    se [resposta("Impressora foi reiniciada?","sim")]
    entao [cria_facto(pergunta("Cabos ligados corretamente?", 2))].

regra s2
    se [resposta("Impressora foi reiniciada?","nao")]
    entao [cria_facto(pergunta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?", 2))].

% Se pergunta cabos ligados corretamente e resposta nao, então pergunta ligar cabos corretamente resolveu?
regra s3
    se [resposta("Cabos ligados corretamente?","nao")]
    entao [cria_facto(pergunta("Ligar cabos corretamente. Resolveu?", 2))].

% Se pergunta cabos ligados corretamente e resposta sim, então perguntar Som anomalo ao picar artigos?
regra s4
    se [resposta("Cabos ligados corretamente?","sim")]
    entao [cria_facto(pergunta("Som anomalo ao picar artigos?", 2))].

% Se pergunta som anomalo ao picar artigos e resposta sim, então perguntar Reiniciar impressora novamente resolveu?
regra s5
    se [resposta("Som anomalo ao picar artigos?","sim")]
    entao [cria_facto(pergunta("Reiniciar impressora novamente. Resolveu?", 2))].

% Se pergunta som anomalo ao picar artigos e resposta nao, então reconfigurar o scanner segundo o manual, resolveu?
regra s6
    se [resposta("Som anomalo ao picar artigos?","nao")]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?", 2))].

% Se reiniciar impressora novamente resolveu, então caso resolvido
regra s7
    se [resposta("Reiniciar impressora novamente. Resolveu?","sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

% Se reiniciar impressora novamente não resolveu, então reconfigurar o scanner segundo o manual, resolveu?
regra s8
    se [resposta("Reiniciar impressora novamente. Resolveu?","nao")]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?", 2))].

% Se reconfigurar o scanner segundo o manual resolveu, então caso resolvido
regra s9
    se [resposta("Reconfigurar o scanner segundo o manual. Resolveu?","sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

% Se reconfigurar o scanner segundo o manual não resolveu, então remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual, resolveu?
regra s10
    se [resposta("Reconfigurar o scanner segundo o manual. Resolveu?","nao")]
    entao [cria_facto(pergunta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?", 2))].

% Se remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual resolveu, então caso resolvido
regra s11
    se [resposta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?","sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

% Se remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual não resolveu, então entrar em contacto com a equipa de peritos
regra s12
    se [resposta("Remover a bateria do scanner, voltar a colocar e reconfigurar segundo o manual. Resolveu?","nao")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra s13
    se [resposta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?","sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s14
    se [resposta("Desligar impressora, aguardar 10 segundos e ligar novamente. Resolveu?","nao")]
    entao [cria_facto(pergunta("Ligar cabos corretamente. Resolveu?", 2))].

regra s15
    se [resposta("Ligar cabos corretamente. Resolveu?","sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

% Se ligar cabos corretamente não resolveu, então perguntar se som anomalo ao picar artigos
regra s16
    se [resposta("Ligar cabos corretamente. Resolveu?","nao")]
    entao [cria_facto(pergunta("Som anomalo ao picar artigos?", 2))].