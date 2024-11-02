opcoes_resposta("NC-TNC", ["ON", "NC", "ESP"]).
opcoes_resposta("NC-NC_INPUT", ["Manualmente", "Scaneada"]).
opcoes_resposta("CN-PI", ["Em curso", "Concluído", "Falhado"]).
opcoes_resposta("CN-Airflow", ["Integração bem sucedida", "Reprocessamento gerou alerta"]).


regra nc01
    se [resposta("Qual é o problema?","Vale/Voucher não entrou no sistema")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", "NC01"))].

regra nc02
    se [resposta("Qual é o problema?","Não é possível utilizar Vale/Voucher")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", "NC02"))].

regra nc03
    se [resposta("Qual é o problema?","Giftcard '94XONX' não encontrado")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", "NC03"))].

regra nc04
    se [resposta("Qual é o problema?","Geração de código de barras para Vale/Voucher")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", "NC04"))].



% ON
regra ncon1
    se [resposta("De que tipo é a Nota de Crédito?","ON")]
    entao [cria_facto(pergunta("Como é que a Nota de Crédito foi introduzida?", "NC-NC_INPUT", "NCON1"))].

regra ncon2
    se [resposta("Como é que a Nota de Crédito foi introduzida?","Manualmente")]
    entao [cria_facto(pergunta("O código foi introduzido corretamente?", "SN", "NCON2"))].

regra ncon3
    se [resposta("Como é que a Nota de Crédito foi introduzida?","Scaneada")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", "NCON3"))].

regra ncon4
    se [resposta("O código foi introduzido corretamente?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", "NCON4"))].

regra ncon5
    se [resposta("O código foi introduzido corretamente?","Não")]
    entao [cria_facto(pergunta("Pedir à loja que introduza o código correto.", "RNR", "NCON5"))].

regra ncon6
    se [resposta("Pedir à loja que introduza o código correto.","Não Resolveu")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", "NCON6"))].

regra ncon7
    se [resposta("Pedir à loja que introduza o código correto.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncon8
    se [sugestao_ack("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'id' retornou algum resultado?", "SN", "NCON8"))].

regra ncon9
    se [resposta("A pesquisa pelo 'id' retornou algum resultado?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.", "NCON9"))].

regra ncon10
    se [resposta("A pesquisa pelo 'id' retornou algum resultado?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'customer_code', na Tabela 'vouchers' da BD 'A'.", "NCON10"))].

regra ncon11
    se [sugestao_ack("Pesquisar pelo Voucher, através do campo 'customer_code', na Tabela 'vouchers' da BD 'A'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'customer_code' retornou algum resultado?", "SN", "NCON11"))].

regra ncon12
    se [resposta("A pesquisa pelo 'customer_code' retornou algum resultado?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.", "NCON12"))].

regra ncon13
    se [resposta("A pesquisa pelo 'customer_code' retornou algum resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon14
    se [sugestao_ack("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'card_number' retornou algum resultado?", "SN", "NCON14"))].

regra ncon15
    se [resposta("A pesquisa pelo 'card_number' retornou algum resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon16
    se [resposta("A pesquisa pelo 'card_number' retornou algum resultado?", "Sim")]
    entao [cria_facto(sugestao("Consultar dashboard das execuções dos Pedidos de Integração de Giftcards, no Kibana.", "NCON16"))].

regra ncon17
    se [sugestao_ack("Consultar dashboard das execuções dos Pedidos de Integração de Giftcards, no Kibana.")]
    entao [cria_facto(pergunta("Em que estado se encontra o último pedido de integração?", "CN-PI", "NCON17"))].

regra ncon18
    se [resposta("Em que estado se encontra o último pedido de integração?", "Em curso")]
    entao [cria_facto(sugestao("Aguardar o término do Processo de Integração de Vouchers.", "NCON18"))].

regra ncon19
    se [sugestao_ack("Aguardar o término do Processo de Integração de Vouchers.")]
    entao [cria_facto(pergunta("Em que estado se encontra o último pedido de integração?", "CN-PI", "NCON19"))].

regra ncon20
    se [resposta("Em que estado se encontra o último pedido de integração?", "Concluído")]
    entao [cria_facto(sugestao("Verificar se o voucher já está disponiível no sistema POS, através do Postman.", "NCON20"))].

regra ncon21
    se [resposta("Pedir à loja para tentar utilizar o Giftcard novamente.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncon22
    se [resposta("Pedir à loja para tentar utilizar o Giftcard novamente.", "Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon23
    se [resposta("Em que estado se encontra o último pedido de integração?", "Falhado")]
    entao [cria_facto(pergunta("Reprocessar Integração de Giftcards via Airflow.", "CN-Airflow", "NCON23"))].

regra ncon24
    se [resposta("Reprocessar Integração de Giftcards via Airflow.", "Integração bem sucedida")]
    entao [cria_facto(sugestao("Verificar se o voucher já está disponiível no sistema POS, através do Postman.", "NCON24"))].

regra ncon25
    se [sugestao_ack("Verificar se o voucher já está disponiível no sistema POS, através do Postman.")]
    entao [cria_facto(pergunta("O pedido via Postman produziu resultado?", "SN", "NCON25"))].

regra ncon26
    se [resposta("O pedido via Postman produziu resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon27
    se [resposta("O pedido via Postman produziu resultado?", "Sim")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Giftcard novamente.", "RNR", "NCON27"))].

regra ncon28
    se [resposta("Reprocessar Integração de Giftcards via Airflow.", "Reprocessamento gerou alerta")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



% NC
regra ncnc1
    se [resposta("De que tipo é a Nota de Crédito?","NC")]
    entao [cria_facto(sugestao("Executar o pedido GET à API do POS, através do Postman.", "NCNC1"))].

regra ncnc2
    se [sugestao_ack("Executar o pedido GET à API do POS, através do Postman.")]
    entao [cria_facto(pergunta("O pedido produziu algum resultado?", "SN", "NCNC2"))].

regra ncnc3
    se [resposta("O pedido produziu algum resultado?", "Sim")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", "NCNC3"))].

regra ncnc4
    se [resposta("O pedido produziu algum resultado?", "Não")]
    entao [cria_facto(sugestao("Pesquisar pela Nota de Crédito, através do campo 'id', na Tabela 'vouchers' da BD A.", "NCNC4"))].

regra ncnc5
    se [sugestao_ack("Pesquisar pela Nota de Crédito, através do campo 'id', na Tabela 'vouchers' da BD A.")]
    entao [cria_facto(pergunta("A pesquisa pelo da Nota de crédito retornou algum resultado?", "SN", "NCNC5"))].

regra ncnc6
    se [resposta("A pesquisa pelo da Nota de crédito retornou algum resultado?", "Sim")]
    entao [cria_facto(pergunta("O método de pagamento da devolução gera um voucher?", "SN", "NCNC6"))].

regra ncnc7
    se [resposta("A pesquisa pelo da Nota de crédito retornou algum resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncnc8
    se [resposta("O método de pagamento da devolução gera um voucher?", "Sim")]
    entao [cria_facto(sugestao("Consultar a dashboard das execuções dos Pedidos de Integração de Vouchers, no Kibana.", "NCNC8"))].

regra ncnc9
    se [sugestao_ack("Consultar a dashboard das execuções dos Pedidos de Integração de Vouchers, no Kibana.")]
    entao [cria_facto(pergunta("Existem pedidos de integração de Vouchers com erros?", "SN", "NCNC9"))].

regra ncnc10
    se [resposta("Existem pedidos de integração de Vouchers com erros?", "Sim")]
    entao [cria_facto(pergunta("Reprocessar Integração de Vouchers via Airflow.", "CN-Airflow", "NCNC10"))].

regra ncnc11
    se [resposta("Reprocessar Integração de Vouchers via Airflow.", "Integração bem sucedida")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", "NCNC11"))].

regra ncnc12
    se [resposta("Reprocessar Integração de Vouchers via Airflow.", "Reprocessamento gerou alerta")]
    entao [cria_facto(sugestao("Criar Voucher manualmente via Postman.", "NCNC12"))].

regra ncnc13
    se [sugestao_ack("Criar Voucher manualmente via Postman.")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", "NCNC13"))].

regra ncnc14
    se [resposta("Existem pedidos de integração de Vouchers com erros?", "Não")]
    entao [cria_facto(pergunta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "SN", "NCNC14"))].

regra ncnc15
    se [resposta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncnc16
    se [resposta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "Não")]
    entao [cria_facto(sugestao("Executar uma integração manual de Vouchers.", "NCNC16"))].

regra ncnc17
    se [sugestao_ack("Executar uma integração manual de Vouchers.")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", "NCNC17"))].

regra ncnc18
    se [resposta("Pedir à loja para tentar utilizar o Voucher novamente.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncnc19
    se [resposta("Pedir à loja para tentar utilizar o Voucher novamente.", "Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncnc20
    se [resposta("O método de pagamento da devolução gera um voucher?", "Não")]
    entao [cria_facto(sugestao("Criar Voucher manualmente via Postman.", "NCNC20"))].

regra ncnc21
    se [sugestao_ack("Criar Voucher manualmente via Postman.")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", "NCNC21"))].


% NC
regra ncesp1
    se [resposta("De que tipo é a Nota de Crédito?","ESP")]
    entao [cria_facto(conclusao("Informar a loja que devem pesquisar pelo número do voucher, removendo o '-', na opção 'Vale Recebido'."))].



explicacao_porque("NC01", "O tipo de nota de crédito determina o tipo de resolução (passo a passo) a seguir.").
explicacao_porque("NC02", "O tipo de nota de crédito determina o tipo de resolução (passo a passo) a seguir.").
explicacao_porque("NC03", "O tipo de nota de crédito determina o tipo de resolução (passo a passo) a seguir.").
explicacao_porque("NC04", "O tipo de nota de crédito determina o tipo de resolução (passo a passo) a seguir.").

explicacao_porque("NCON1", "Quando o código é introduzido manualmente, ocorre por vezes um erro, dando a entender que a nota de crédito não existe.").
explicacao_porque("NCON2", "Esta questão assegura que não houve erro humano na introdução do código.").
explicacao_porque("NCON3", "Esta pesquisa verifica se o voucher foi criado com sucesso e está na base de dados.").
explicacao_porque("NCON4", "Esta pesquisa verifica se o voucher foi criado com sucesso e está na base de dados.").
explicacao_porque("NCON5", "Como o código foi introduzido incorretamente, deve-se solicitar à loja que o reintroduza corretamente.").
explicacao_porque("NCON6", "Esta pesquisa verifica se o voucher foi criado com sucesso e está na base de dados.").
explicacao_porque("NCON8", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCON9", "Esta pesquisa verifica se o voucher foi integrado com sucesso.").
explicacao_porque("NCON10", "A pesquisa permite confirmar se o cliente possui algum voucher por utilizar, associado ao mesmo, para encontrar o voucher em questão.").
explicacao_porque("NCON11", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCON12", "Esta pesquisa verifica se o voucher foi integrado com sucesso.").
explicacao_porque("NCON14", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCON16", "É necessário confirmar se existe algum pedido de integração com erros, para identificar problemas na integração do voucher no sistema POS.").
explicacao_porque("NCON17", "O tipo de pedido de integração determina o tipo de resolução (passo a passo) a seguir.").
explicacao_porque("NCON18", "Se o processo de integração onde o voucher se encontra está em curso, é necessário aguardar pela sua conclusão.").
explicacao_porque("NCON19", "O tipo de pedido de integração determina o tipo de resolução (passo a passo) a seguir.").
explicacao_porque("NCON20", "Foi possível confirmar que o voucher está num pedido de integração que foi bem-sucedido. Como este processo demora algum tempo, a loja pode não ter conseguido utilizá-lo de imediato. Contudo, como já teve sucesso, deve-se solicitar à loja que tente novamente.").
explicacao_porque("NCON23", "Como o pedido de integração onde o voucher se encontra não teve sucesso, deve-se reprocessar o pedido para que o voucher seja integrado.").
explicacao_porque("NCON24", "Esta verificação serve para confirmar que o voucher já se encontra disponível no sistema POS. É importante fazer esta verificação antes de pedir à loja para tentar novamente.").
explicacao_porque("NCON25", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCON27", "Foi possível confirmar que o voucher está num pedido de integração que foi bem-sucedido. Como este processo demora algum tempo, a loja pode não ter conseguido utilizá-lo de imediato. Contudo, como já teve sucesso, deve-se solicitar à loja que tente novamente.").


explicacao_porque("NCNC1", "Esta pesquisa confirma se o voucher foi criado com sucesso e está registado na base de dados.").
explicacao_porque("NCNC2", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCNC3", "Como o voucher já existe no sistema POS, deve-se solicitar à loja que tente novamente.").
explicacao_porque("NCNC4", "Esta pesquisa é feita para confirmar que o voucher foi criado com sucesso e existe.").
explicacao_porque("NCNC5", "Esta questão permite compreender o resultado da ação anterior.").
explicacao_porque("NCNC6", "Esta pergunta é feita para perceber como lidar com o problema.").
explicacao_porque("NCNC8", "É necessário confirmar se existe algum pedido de integração com erros, para identificar problemas na integração do voucher no sistema POS.").
explicacao_porque("NCNC9", "Esta questão permite compreender o resultado da consulta anterior.").
explicacao_porque("NCNC10", "Em caso de pedidos de integração com erros, deve-se reprocessá-los para que o voucher seja integrado no sistema POS.").
explicacao_porque("NCNC11", "Após criação manual, o voucher encontra-se pronto para ser usado.").
explicacao_porque("NCNC12", "O reprocessamento terminou com erros e gerou um alerta. Isto indica que o voucher não poderá ser integrado no sistema POS. Para resolver, deve-se utilizar o Postman para realizar uma criação manual.").
explicacao_porque("NCNC13", "Como o voucher já existe no sistema POS, deve-se solicitar à loja que tente novamente.").
explicacao_porque("NCNC14", "A integração de um voucher pode demorar alguns minutos, portanto é possível que ainda esteja em processo. Deve-se verificar se há mensagens retidas no Rabbit para perceber se a integração ainda está a decorrer ou se houve algum problema.").
explicacao_porque("NCNC16", "Como não há pedidos de integração com erro ou mensagens retidas numa fila do Rabbit, é possível que o voucher ainda esteja a ser integrado. No entanto, para acelerar o processo, devemos exexutar uma integração manual de Vouchers, para não deixar o cliente à espera.").
explicacao_porque("NCNC17", "O voucher encontra-se pronto para ser usado.").
explicacao_porque("NCNC20", "O voucher encontra-se pronto para ser usado.").
explicacao_porque("NCNC21", "Após criação manual, o voucher encontra-se pronto para ser usado.").