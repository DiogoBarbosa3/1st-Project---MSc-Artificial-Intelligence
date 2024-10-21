regra f01
    se [resposta("Qual é o problema?","Funcionário, associado a uma venda, não reconhecido pelo sistema")]
    entao [cria_facto(pergunta("Possui dados referentes à fatura?", 2))].

regra f02
    se [resposta("Qual é o problema?","Não consegue efetuar devolução, sistema não reconhece funcionário")]
    entao [cria_facto(pergunta("Possui dados referentes à fatura?", 2))].

regra f1
    se [resposta("Possui dados referentes à fatura?","Não")]
    entao [cria_facto(sugestao("Pedir à loja informação da fatura"))].

regra f2
    se [sugestao_ack("Pedir à loja informação da fatura")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionário associado"))].

regra f3
    se [resposta("Possui dados referentes à fatura?","Não")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionário associado"))].

regra f4
    se [sugestao_ack("Pesquisar pela fatura no sistema de POS (Point-of-Sale) e extrair identificador do funcionário associado")]
    entao [cria_facto(pergunta("Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?", 2))].

regra f5
    se [resposta("Pesquisando pelo campo 'external_platform_id', na coleção 'Employees', na BD interna A existe associação entre o funcionário e o POS?", "Não")]
    entao [cria_facto(pergunta("Através do campo 'code',o funcionário existe na coleção 'Employee', na BD interna A?", 2))].

regra f6
    se [resposta("Através do campo 'code',o funcionário existe na coleção 'Employee', na BD interna A?", "Não")]
    entao [cria_facto(sugestao("Criar funcionário manualmente"))].

regra f7
    se [sugestao_ack("Criar funcionário manualmente")]
    entao [cria_facto(pergunta("Através do campo 'external_platform_id', na tabela 'employees', na BD interna B, existe associação entre o funcionário e o POS?", 2))].

regra f8
    se [resposta("Através do campo 'code',o funcionário existe na coleção 'Employees', na BD interna A?", "Sim")]
    entao [cria_facto(pergunta("Através do campo 'external_platform_id', na tabela 'employees', na BD interna B, existe associação entre o funcionário e o POS?", 2))].

regra f9
    se [resposta("Pesquisando pelo campo 'external_platform_id', na coleção 'Employees',  na BD interna A existe associação entre o funcionário e o POS?", "Sim")]
    entao [cria_facto(pergunta("Através do campo 'external_platform_id', na tabela 'employees', na BD interna B, existe associação entre o funcionário e o POS?", 2))].


regra f10
    se [resposta("Através do campo 'external_platform_id', na tabela 'employees', na BD interna B, existe associação entre o funcionário e o POS?", "Não")]
    entao [cria_facto(pergunta("Através do campo 'code', na tabela 'employees',  na BD interna B, o funcionário existe?", 2))].


regra f11
    se [resposta("Através do campo 'code', na tabela 'employees',  na BD interna B, o funcionário existe?","Não")]
    entao [cria_facto(sugestao("Criar funcionário manualmente e associá-lo a plataformas externas"))].

regra f12
    se [sugestao_ack("Criar funcionário manualmente e associá-lo a plataformas externas")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status':'Error'?", 2))].

    
regra f13
    se [resposta("Através do campo 'code', na tabela 'employees', na BD interna B, o funcionário existe?", "Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status':'Error'?", 2))].

regra f14
    se [resposta("Através do campo 'external_platform_id', na tabela 'employees', na BD interna B, existe associação entre o funcionário e o POS?", "Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na DB interna A, existem eventos com 'status':'Error'?", 2))].


regra f15
    se [resposta("Na coleção de eventos na DB interna A, existem eventos com 'status':'Error'?", "Sim")]
    entao [cria_facto(pergunta("Correr reprocessamento de eventos através do Postman. Resolveu?", 2))].

regra f16
    se [resposta("Correr reprocessamento de eventos através do Postman. Resolveu?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))]. 

regra f17
    se [resposta("Correr reprocessamento de eventos através do Postman. Resolveu?", "Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))]. 


regra f18
    se [resposta("Na coleção de eventos na DB interna A, existem eventos com 'status':'Error'?", "Não")]
    entao [cria_facto(pergunta("Existem eventos presos na respetiva Queue no RabbitMQ?", 2))].

regra f19
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra f20
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?", "Sim")]
    entao [cria_facto(pergunta("Mover as mensagens para voltarem a ser consumidas. Resolveu", 2))].

regra f21
    se [resposta("Mover as mensagens para voltarem a ser consumidas. Resolveu?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra f22
    se [resposta("Mover as mensagens para voltarem a ser consumidas. Resolveu?", "Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].