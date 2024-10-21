regra f01
    se [resposta("Qual é o problema?","Funcionário, associado a uma venda, não reconhecido pelo sistema")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", 2, 1))].

regra f02
    se [resposta("Qual é o problema?","Não é possível efetuar devolução, o sistema não reconhece funcionário")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", 2, 1))].

regra f1
    se [resposta("Possui os dados referentes à fatura?","Não")]
    entao [cria_facto(sugestao("Pedir à loja informação da fatura"))].

regra f2
    se [sugestao_ack("Pedir informação da fatura à loja")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair o identificador do funcionário associado"))].

regra f3
    se [resposta("Possui os dados referentes à fatura?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair o identificador do funcionário associado"))].

regra f4
    se [sugestao_ack("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair o identificador do funcionário associado")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A. Verifica-se a associação entre o funcionário e o POS?", 2, 1))].

regra f5
    se [resposta("Pesquisar pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A. Verifica-se a associação entre o funcionário e o POS?", "Não")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'code', na coleção 'Employee', na BD interna A. Verifica-se que o funcionário existe?", 2, 1))].

regra f6
    se [resposta("Pesquisar pelo campo 'code', na coleção 'Employee', na BD interna A. Verifica-se que o funcionário existe?", "Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente"))].

regra f7
    se [sugestao_ack("Criar o funcionário manualmente")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", 2, 1))].

regra f8
    se [resposta("Pesquisar pelo campo 'code', na coleção 'Employee', na BD interna A. Verifica-se que o funcionário existe?", "Sim")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B, Verifica-se a associação entre o funcionário e o POS?", 2, 1))].

regra f9
    se [resposta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", "Sim")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", 2, 1))].

regra f10
    se [resposta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", "Não")]
    entao [cria_facto(pergunta("Pesquisar pelo campo 'code', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS??", 2, 1))].

regra f11
    se [resposta("Pesquisar pelo campo 'code', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?","Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente e associá-lo às plataformas externas"))].

regra f12
    se [sugestao_ack("Criar o funcionário manualmente e associá-lo às plataformas externas")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status': 'Error'?", 2, 1))].

regra f13
    se [resposta("Pesquisar pelo campo 'code', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", "Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status': 'Error'?", 2, 1))].

regra f14
    se [resposta("Pesquisar pelo campo 'external_platform_id', na tabela 'employees', na BD interna B. Verifica-se a associação entre o funcionário e o POS?", "Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status': 'Error'?", 2, 1))].

regra f15
    se [resposta("Na coleção de eventos na DB interna A, existem eventos com 'status': 'Error'?", "Sim")]
    entao [cria_facto(pergunta("Efetuar reprocessamento de eventos através do Postman. Resolveu?", 2, 1))].

regra f16
    se [resposta("Efetuar reprocessamento de eventos através do Postman. Resolveu?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))]. 

regra f17
    se [resposta("Efetuar reprocessamento de eventos através do Postman. Resolveu?", "Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))]. 

regra f18
    se [resposta("Na coleção de eventos na DB interna A, existem eventos com 'status': 'Error'?", "Não")]
    entao [cria_facto(pergunta("Existem eventos presos na respetiva Queue no RabbitMQ?", 2, 1))].

regra f19
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra f20
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?", "Sim")]
    entao [cria_facto(pergunta("Mover as mensagens para voltarem a ser consumidas. Resolveu", 2, 1))].

regra f21
    se [resposta("Mover as mensagens para voltarem a ser consumidas. Resolveu?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra f22
    se [resposta("Mover as mensagens para voltarem a ser consumidas. Resolveu?", "Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].