regra s01
    se [resposta("Qual é o problema?","Scanner não lê artigo")]
    entao [cria_facto(pergunta("A impressora possui a luz acesa?", "SN", "S01"))].

regra s02
    se [resposta("Qual é o problema?","Scanner não funciona")]
    entao [cria_facto(pergunta("A impressora possui a luz acesa?", "SN", "S02"))].

regra s1
    se [resposta("A impressora possui a luz acesa?","Sim")]
    entao [cria_facto(pergunta("Os cabos da impressora estão conectados corretamente?", "SN", "S1"))].

regra s2
    se [resposta("A impressora possui a luz acesa?","Não")]
    entao [cria_facto(pergunta("Desligar a impressora, aguardar 10 segundos e ligar novamente.", "RNR", "S2"))].

regra s3
    se [resposta("Os cabos da impressora estão conectados corretamente?","Não")]
    entao [cria_facto(pergunta("Conectar os cabos corretamente.", "RNR", "S3"))].

regra s4
    se [resposta("Os cabos da impressora estão conectados corretamente?","Sim")]
    entao [cria_facto(pergunta("Verifica-se um som anómalo a ler/scanear artigos?", "SN", "S4"))].

regra s5
    se [resposta("Verifica-se um som anómalo a ler/scanear artigos?","Sim")]
    entao [cria_facto(pergunta("Reiniciar a impressora novamente.", "RNR", "S5"))].

regra s6
    se [resposta("Verifica-se um som anómalo a ler/scanear artigos?","Não")]
    entao [cria_facto(pergunta("Reconfigurar o scanner, segundo o manual.", "RNR", "S6"))].

regra s7
    se [resposta("Reiniciar a impressora novamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s8
    se [resposta("Reiniciar a impressora novamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Reconfigurar o scanner, segundo o manual.", "RNR", "S8"))].

regra s9
    se [resposta("Reconfigurar o scanner, segundo o manual.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s10
    se [resposta("Reconfigurar o scanner, segundo o manual.","Não Resolveu")]
    entao [cria_facto(pergunta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.", "RNR", "S10"))].

regra s11
    se [resposta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s12
    se [resposta("Remover a bateria do scanner, voltar a inserir e reconfigurar, segundo o manual.","Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra s13
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligar novamente.","Resolveu") e
        resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra s14
    se [resposta("Desligar a impressora, aguardar 10 segundos e ligar novamente.","Não Resolveu") e
        resposta("A impressora foi reiniciada?","Não")]
    entao [cria_facto(pergunta("Os cabos estão ligados corretamente?", "SN", "S14"))].

regra s15
    se [resposta("Conectar os cabos corretamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra s16
    se [resposta("Conectar os cabos corretamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Verifica-se um som anómalo a ler/scanear artigos?", "SN", "S16"))].


explicacao_porque("S01", "O scanner está conectado à impressora, e muitos problemas de hardware e software são resolvidos com um simples reinício, pois isso limpa a cache e reinicia o sistema.").
explicacao_porque("S02", "O scanner está conectado à impressora, e muitos problemas de hardware e software são resolvidos com um simples reinício, pois isso limpa a cache e reinicia o sistema.").

explicacao_porque("S1", "É importante verificar se os cabos do scanner estão devidamente conectados, pois uma má conexão impede a comunicação com o sistema POS.").
explicacao_porque("S2", "Diversos problemas de hardware e software resolvem-se com um reinício simples, que limpa a cache e reinicia o sistema.").
explicacao_porque("S3", "A confirmação das conexões dos cabos poderá permitar que o scanner volte a ler artigos corretamente.").
explicacao_porque("S4", "Um som incomum ao ler artigos indica que o scanner não está a funcionar corretamente.").
explicacao_porque("S5", "Para diagnosticar, realiza-se um novo reinício para verificar se o problema pode ser resolvido sem a necessidade de reconfiguração.").
explicacao_porque("S6", "Como as tentativas anteriores não produziram efeito, é necessário reconfigurar o scanner.").
explicacao_porque("S8", "Como as tentativas anteriores não produziram efeito, é necessário reconfigurar o scanner.").
explicacao_porque("S10", "A remoção da bateria desliga o scanner por completo, exigindo uma nova configuração.").
explicacao_porque("S14", "Se o reinício da impressora não resolver, é importante verificar se todos os cabos do scanner estão devidamente conectados.").
explicacao_porque("S16", "Um som incomum ao ler artigos indica que o scanner não está a funcionar corretamente.").