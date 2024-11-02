regra f01
    se [resposta("Qual é o problema?","Funcionário, associado a uma venda, não é reconhecido pelo sistema")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", "SN", "F01"))].

regra f02
    se [resposta("Qual é o problema?","Não é possível efetuar devolução, o sistema não reconhece o funcionário")]
    entao [cria_facto(pergunta("Possui os dados referentes à fatura?", "SN", "F02"))].

regra f1
    se [resposta("Possui os dados referentes à fatura?","Não")]
    entao [cria_facto(sugestao("Solicitar dados da fatura à loja.", "F1"))].

regra f2
    se [sugestao_ack("Solicitar dados da fatura à loja.")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.", "F2"))].

regra f3
    se [resposta("Possui os dados referentes à fatura?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.", "F3"))].

regra f4
    se [sugestao_ack("Pesquisar pela fatura no sistema de POS e extrair o identificador do funcionário associado.")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.", "F4"))].

regra f5
    se [sugestao_ack("Pesquisar pelo campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.")]
    entao [cria_facto(pergunta("O funcionário está associado ao POS, na BD interna 'A'?", "SN", "F5"))].

regra f6
    se [resposta("O funcionário está associado ao POS, na BD interna 'A'?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'code', na Coleção 'Employees', na BD interna 'A'.", "F6"))].

regra f7
    se [sugestao_ack("Pesquisar pelo campo 'code', na Coleção 'Employees', na BD interna 'A'.")]
    entao [cria_facto(pergunta("O funcionário existe na BD interna 'A'?", "SN", "F7"))].

regra f8
    se [resposta("O funcionário existe na BD interna 'A'?","Sim")]
    entao [cria_facto(sugestao("Preencher o campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.", "F8"))].

regra f9
    se [resposta("O funcionário está associado ao POS, na BD interna 'A'?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.", "F9"))].

regra f10
    se [sugestao_ack("Preencher o campo 'external_platform_id', na Coleção 'Employees', na BD interna 'A'.")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.", "F10"))].

regra f11
    se [resposta("O funcionário existe na BD interna 'A'?","Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente, na BD interna 'A', e associá-lo às plataformas externas.", "F11"))].

regra f12
    se [sugestao_ack("Criar o funcionário manualmente, na BD interna 'A', e associá-lo às plataformas externas.")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.", "F12"))].

regra f13
    se [sugestao_ack("Pesquisar pelo campo 'external_platform_id', na Tabela 'employees', na BD interna 'B'.")]
    entao [cria_facto(pergunta("O funcionário está associado ao POS, na BD interna 'B'?", "SN", "F13"))].

regra f14
    se [resposta("O funcionário está associado ao POS, na BD interna 'B'?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido."))].

regra f15
    se [resposta("O funcionário está associado ao POS, na BD interna 'B'?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo campo 'code', na Tabela 'employees', na BD interna 'B'.", "F15"))].

regra f16
    se [sugestao_ack("Pesquisar pelo campo 'code', na Tabela 'employees', na BD interna 'B'.")]
    entao [cria_facto(pergunta("O funcionário existe na BD interna 'B'?", "SN", "F16"))].

regra f17
    se [resposta("O funcionário existe na BD interna 'B'?","Sim")]
    entao [cria_facto(sugestao("Preencher o campo 'external_platform_id', na Tabela 'Employees', na BD interna B.", "F17"))].

regra f18
    se [resposta("O funcionário existe na BD interna 'B'?","Não")]
    entao [cria_facto(sugestao("Criar o funcionário manualmente, na BD interna 'B', e associá-lo às plataformas externas.", "F18"))].

regra f19
    se [sugestao_ack("Preencher o campo 'external_platform_id', na Tabela 'Employees', na BD interna B.")]
    entao [cria_facto(conclusao("Caso resolvido."))].

regra f20
    se [sugestao_ack("Criar o funcionário manualmente, na BD interna 'B', e associá-lo às plataformas externas.")]
    entao [cria_facto(conclusao("Caso resolvido."))].


explicacao_porque("F01", "É necessário obter a informação da fatura para permitir a pesquisa da mesma no sistema POS.").
explicacao_porque("F02", "É necessário obter a informação da fatura para permitir a pesquisa da mesma no sistema POS.").
explicacao_porque("F1", "A informação do funcionário, presenta na fatura, é essencial para as pesquisas a realizar em passos seguintes.").
explicacao_porque("F2", "A informação do funcionário, presenta na fatura, é essencial para as pesquisas a realizar em passos seguintes.").
explicacao_porque("F3", "A informação do funcionário, presenta na fatura, é essencial para as pesquisas a realizar em passos seguintes.").
explicacao_porque("F4", "Esta pesquisa verifica se o funcionário existe no sistema 'A' e está associado ao POS.").
explicacao_porque("F5", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("F6", "Esta pesquisa permite verificar se o funcionário existe mas não está associado ao sistema POS.").
explicacao_porque("F7", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("F8", "O funcionário foi encontrado, no entanto, por não possuir plataformas externas, não está associado ao sistema POS.").
explicacao_porque("F9", "Esta pesquisa verifica se o funcionário existe no sistema 'B' e está associado ao POS.").
explicacao_porque("F10", "Esta pesquisa verifica se o funcionário existe no sistema 'B' e está associado ao POS.").
explicacao_porque("F11", "Como o funcionário não foi encontrado no sistema 'A', será necessário criá-lo manualmente e associá-lo às plataformas externas.").
explicacao_porque("F12", "Esta pesquisa verifica se o funcionário existe no sistema 'B' e está associado ao POS.").
explicacao_porque("F13", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("F15", "Esta pesquisa permite verificar se o funcionário existe mas não está associado ao sistema POS.").
explicacao_porque("F16", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("F17", "O funcionário foi encontrado, no entanto, por não possuir plataformas externas, não está associado ao sistema POS.").
explicacao_porque("F18", "Como o funcionário não foi encontrado no sistema 'B', será necessário criá-lo manualmente e associá-lo às plataformas externas.").