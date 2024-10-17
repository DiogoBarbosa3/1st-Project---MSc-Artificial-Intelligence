regra s01
    se [resposta("Qual é o problema?","Scanner não lê artigo")]
    entao [cria_facto(pergunta("A impressora foi reiniciada?", 2, 1))].

regra s02
    se [resposta("Qual é o problema?","Scanner não funciona")]
    entao [cria_facto(pergunta("A impressora foi reiniciada?", 2, 1))].

regra s1
    se [resposta("A impressora foi reiniciada?","Sim")]
    entao [cria_facto(pergunta("Os cabos estão ligados corretamente?", 2, 1))].

regra s2
    se [resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(pergunta("Desligar a impressora, aguardar 10 segundos e ligá-la novamente. Resolveu?", 2, 1))].

regra s3
    se [resposta("Os cabos estão ligados corretamente?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos corretamente. Resolveu?", 2, 1))].

regra s4
    se [resposta("Os cabos estão ligados corretamente?","Sim")]
    entao [cria_facto(pergunta("Existe um som anómalo ao ler artigos?", 2, 1))].

regra s5
    se [resposta("Existe um som anómalo ao ler artigos?","Sim")]
    entao [cria_facto(pergunta("Reiniciar a impressora novamente. Resolveu?", 2, 1))].

regra s6
    se [resposta("Existe um som anómalo ao ler artigos?","Não")]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?", 2, 1))].

regra s7
    se [resposta("Reiniciar a impressora novamente. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s8
    se [resposta("Reiniciar a impressora novamente. Resolveu?","Não")]
    entao [cria_facto(pergunta("Reconfigurar o scanner segundo o manual. Resolveu?", 2, 1))].

regra s9
    se [resposta("Reconfigurar o scanner segundo o manual. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s10
    se [resposta("Reconfigurar o scanner segundo o manual. Resolveu?","Não")]
    entao [cria_facto(pergunta("Remover a bateria do scanner, voltar a colocá-la e reconfigurar segundo o manual. Resolveu?", 2, 1))].

regra s11
    se [resposta("Remover a bateria do scanner, voltar a colocá-la e reconfigurar segundo o manual. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s12
    se [resposta("Remover a bateria do scanner, voltar a colocá-la e reconfigurar segundo o manual. Resolveu?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra s13
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligá-la novamente. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s14
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligá-la novamente. Resolveu?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos corretamente. Resolveu?", 2, 1))].

regra s15
    se [resposta("Ligar os cabos corretamente. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra s16
    se [resposta("Ligar os cabos corretamente. Resolveu?","Não")]
    entao [cria_facto(pergunta("Existe um som anómalo ao ler artigos?", 2, 1))].