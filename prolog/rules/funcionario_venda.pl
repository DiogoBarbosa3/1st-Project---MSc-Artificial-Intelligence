regra f01
    se [resposta("Qual é o problema?","Funcionário, associado a uma venda, não é reconhecido pelo sistema")]
    entao [cria_facto(pergunta("Possui dados referentes à fatura?", 2, 1))].

regra f02
    se [resposta("Qual é o problema?","Não é possível efetuar devolução, sistema não reconhece funcionário")]
    entao [cria_facto(pergunta("Possui dados referentes à fatura?", 2, 1))].

regra f1
    se [resposta("Possui dados referentes à fatura?","Não")]
    entao [cria_facto(pergunta("Pedir à loja informação da fatura e pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionario associado. Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?", 2, 1))].

regra f2
    se [resposta("Possui dados referentes à fatura?","Sim")]
    entao [cria_facto(pergunta("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionario associado. Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?", 2, 1))].

regra f3
    se [resposta("Pedir à loja informação da fatura e pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionario associado. Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos corretamente. Resolveu?", 2, 1))].

regra f4
    se [resposta("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionario associado. Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?","Sim")]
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