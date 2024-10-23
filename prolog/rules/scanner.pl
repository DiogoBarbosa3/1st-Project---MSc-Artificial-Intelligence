regra s01
    se [resposta("Qual é o problema?","Scanner não lê artigo")]
    entao [cria_facto(pergunta("A impressora foi reiniciada?", "SN", 1))].

regra s02
    se [resposta("Qual é o problema?","Scanner não funciona")]
    entao [cria_facto(pergunta("A impressora foi reiniciada?", "SN", 1))].

regra s1
    se [resposta("A impressora foi reiniciada?","Sim")]
    entao [cria_facto(pergunta("Os cabos da impressora estão conectados corretamente?", "SN", 1))].

regra s2
    se [resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(pergunta("Desligar a impressora, aguardar 10 segundos e ligar novamente.", "RNR", 1))].

regra s3
    se [resposta("Os cabos da impressora estão conectados corretamente?","Não")]
    entao [cria_facto(pergunta("Conectar os cabos corretamente.", "RNR", 1))].

regra s4
    se [resposta("Os cabos da impressora estão conectados corretamente?","Sim")]
    entao [cria_facto(pergunta("Verifica-se um som anómalo a ler/scanear artigos?", "SN", 1))].

regra s5
    se [resposta("Verifica-se um som anómalo a ler/scanear artigos?","Sim")]
    entao [cria_facto(pergunta("Reiniciar a impressora novamente.", "RNR", 1))].

regra s6
    se [resposta("Verifica-se um som anómalo a ler/scanear artigos?","Não")]
    entao [cria_facto(pergunta("Reconfigurar o scanner, segundo o manual.", "RNR", 1))].

regra s7
    se [resposta("Reiniciar a impressora novamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s8
    se [resposta("Reiniciar a impressora novamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Reconfigurar o scanner, segundo o manual.", "RNR", 1))].

regra s9
    se [resposta("Reconfigurar o scanner, segundo o manual.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s10
    se [resposta("Reconfigurar o scanner, segundo o manual.","Não Resolveu")]
    entao [cria_facto(pergunta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.", "RNR", 1))].

regra s11
    se [resposta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s12
    se [resposta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.","Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra s13
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligá-la novamente.","Resolveu") e
        resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s14
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligá-la novamente.","Não Resolveu") e
        resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(pergunta("Os cabos estão ligados corretamente?", "SN", 1))].

regra s15
    se [resposta("Conectar os cabos corretamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra s16
    se [resposta("Conectar os cabos corretamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Verifica-se um som anómalo a ler/scanear artigos?", "SN", 1))].