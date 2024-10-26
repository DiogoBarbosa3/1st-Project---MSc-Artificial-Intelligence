regra f01
    se [resposta("Qual é o problema?","Funcionário, associado a uma venda, não reconhecido pelo sistema")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", "SN", 1))].

regra f02
    se [resposta("Qual é o problema?","Não é possível efetuar devolução, o sistema não reconhece o funcionário")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", "SN", 1))].

regra f1
    se [resposta("Possui os dados referentes à fatura?","Não")]
    entao [cria_facto(sugestao("Solicitar dados da fatura à loja.", 1))].

regra f2
    se [sugestao_ack("Solicitar dados da fatura à loja.")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.", 1))].

regra f3
    se [resposta("Possui os dados referentes à fatura?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.", 1))].

regra f4
    se [sugestao_ack("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.", 1))].

regra f5
    se [sugestao_ack("Pesquisar pelo campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.")]
    entao [cria_facto(pergunta("O funcionário está associado ao POS, na BD interna 'A'?", "SN", 1))].

regra f6
    se [resposta("O funcionário está associado ao POS, na BD interna 'A'?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'code', na Coleção 'Employees', na BD interna 'A'.", 1))].

regra f7
    se [sugestao_ack("Pesquisar pelo campo 'code', na Coleção 'Employees', na BD interna 'A'.")]
    entao [cria_facto(pergunta("O funcionário existe na BD interna 'A'?", "SN", 1))].

regra f8
    se [resposta("O funcionário existe na BD interna 'A'?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.", 1))].

regra f9
    se [pergunta("O funcionário está associado ao POS, na BD interna 'A'?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.", 1))].

regra f10
    se [sugestao_ack("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.")]
    entao [cria_facto(pergunta("O funcionário está associado ao POS, na BD interna 'B'?", "SN", 1))].

regra f11
    se [resposta("O funcionário existe na BD interna 'A'?","Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente.", 1))].

regra f12
    se [sugestao_ack("Criar o funcionário manualmente.")]
    entao [cria_facto(pergunta("O funcionário está associado ao POS, na BD interna 'B'?", "SN", 1))].

regra f13
    se [resposta("O funcionário está associado ao POS, na BD interna 'B'?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'code', na Tabela 'employees', na BD interna 'B'.", 1))].

regra f14
    se [sugestao_ack("Pesquisar pelo campo 'code', na Tabela 'employees', na BD interna 'B'.")]
    entao [cria_facto(pergunta("O funcionário existe na BD interna 'B'?", "SN", 1))].

regra f15
    se [resposta("O funcionário existe na BD interna 'B'?","Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente e associá-lo às plataformas externas.", 1))].

regra f16
    se [sugestao_ack("Criar o funcionário manualmente e associá-lo às plataformas externas.")]
    entao [cria_facto(pergunta("Na coleção de eventos na BD interna 'B', existem eventos com 'status': 'Error'?", "SN", 1))].

regra f17
    se [resposta("O funcionário existe na BD interna 'B'?","Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na BD interna 'B', existem eventos com 'status': 'Error'?", "SN", 1))].

regra f18
    se [resposta("O funcionário está associado ao POS, na BD interna 'B'?","Sim")]
    entao [cria_facto(pergunta("Na coleção de eventos na BD interna 'B', existem eventos com 'status': 'Error'?", "SN", 1))].

regra f19
    se [resposta("Na coleção de eventos na BD interna 'B', existem eventos com 'status': 'Error'?","Sim")]
    entao [cria_facto(pergunta("Correr o reprocessamento de eventos, através do Postman.", "RNR", 1))].

regra f20
    se [resposta("Na coleção de eventos na BD interna 'B', existem eventos com 'status': 'Error'?","Não")]
    entao [cria_facto(pergunta("Existem eventos presos na respetiva Queue no RabbitMQ?", "SN", 1))].

regra f21
    se [resposta("Correr o reprocessamento de eventos, através do Postman.","Resolveu")]
    entao [cria_facto(conclusao("Caso resolvido."))].

regra f22
    se [resposta("Correr o reprocessamento de eventos, através do Postman.","Não Resolveu")]
    entao [cria_facto(sugestao("Entrar em contacto com a equipa de peritos.", 1))].

regra f23
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?","Sim")]
    entao [cria_facto(pergunta("Mover as mensagens, no RabbitMQ, para voltarem a ser consumidas.", "RNR", 1))].

regra f24
    se [resposta("Existem eventos presos na respetiva Queue no RabbitMQ?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra f25
    se [resposta("Mover as mensagens, no RabbitMQ, para voltarem a ser consumidas.","Resolveu")]
    entao [cria_facto(conclusao("Caso resolvido."))].

regra f26
    se [resposta("Mover as mensagens, no RabbitMQ, para voltarem a ser consumidas.","Não Resolveu")]
    entao [cria_facto(sugestao("Entrar em contacto com a equipa de peritos.", 1))].