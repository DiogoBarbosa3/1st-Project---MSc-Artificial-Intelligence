opcoes_resposta("NC-TNC", ["ON", "NC", "ESP"]).
opcoes_resposta("NC-NC_INPUT", ["Manualmente", "Scaneada"]).
opcoes_resposta("CN-PI", ["Em curso", "Concluído", "Falhado"]).
opcoes_resposta("CN-Airflow", ["Integração bem sucedida", "Reprocessamento gerou alerta"]).


regra nc01
    se [resposta("Qual é o problema?","Vale/Voucher não entrou no sistema")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", 1))].

regra nc02
    se [resposta("Qual é o problema?","Não consegue utilizar Vale/Voucher")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", 1))].

regra nc03
    se [resposta("Qual é o problema?","Giftcard '94XONX' não encontrado")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", 1))].

regra nc04
    se [resposta("Qual é o problema?","Geração de código de barras para Vale/Voucher")]
    entao [cria_facto(pergunta("De que tipo é a Nota de Crédito?", "NC-TNC", 1))].



% ON
regra ncon1
    se [resposta("De que tipo é a Nota de Crédito?","ON")]
    entao [cria_facto(pergunta("Como é que a Nota de Crédito foi introduzida?", "NC-NC_INPUT", 1))].

regra ncon2
    se [resposta("Como é que a Nota de Crédito foi introduzida?","Manualmente")]
    entao [cria_facto(pergunta("O código foi introduzido corretamente?", "SN", 1))].

regra ncon3
    se [resposta("Como é que a Nota de Crédito foi introduzida?","Scaneada")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", 1))].

regra ncon4
    se [resposta("O código foi introduzido corretamente?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", 1))].

regra ncon5
    se [resposta("O código foi introduzido corretamente?","Não")]
    entao [cria_facto(pergunta("Pedir à loja que introduza o código correto.", "RNR", 1))].

regra ncon6
    se [resposta("Pedir à loja que introduza o código correto.","Não Resolveu")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.", 1))].

regra ncon7
    se [resposta("Pedir à loja que introduza o código correto.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncon8
    se [sugestao_ack("Pesquisar pelo Voucher, através do campo 'id', na Tabela 'vouchers' da BD 'A'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'id' retornou algum resultado?", "SN", 1))].

regra ncon9
    se [resposta("A pesquisa pelo 'id' retornou algum resultado?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.", 1))].

regra ncon10
    se [resposta("A pesquisa pelo 'id' retornou algum resultado?","Não")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'customer_code', na Tabela 'vouchers' da BD 'A'.", 1))].

regra ncon11
    se [sugestao_ack("Pesquisar pelo Voucher, através do campo 'customer_code', na Tabela 'vouchers' da BD 'A'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'customer_code' retornou algum resultado?", "SN", 1))].

regra ncon12
    se [resposta("A pesquisa pelo 'customer_code' retornou algum resultado?","Sim")]
    entao [cria_facto(sugestao("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.", 1))].

regra ncon13
    se [resposta("A pesquisa pelo 'customer_code' retornou algum resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon14
    se [sugestao_ack("Pesquisar pelo Giftcard, através do campo 'card_number', na Coleção 'Giftcards' da BD 'B'.")]
    entao [cria_facto(pergunta("A pesquisa pelo 'card_number' retornou algum resultado?", "SN", 1))].

regra ncon15
    se [resposta("A pesquisa pelo 'card_number' retornou algum resultado?", "Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon16
    se [resposta("A pesquisa pelo 'card_number' retornou algum resultado?", "Sim")]
    entao [cria_facto(sugestao("Consultar dashboard das execuções dos Pedidos de Integração de Giftcards, no Kibana.", 1))].

regra ncon17
    se [sugestao_ack("Consultar dashboard das execuções dos Pedidos de Integração de Giftcards, no Kibana.")]
    entao [cria_facto(pergunta("Em que estado se encontra o último pedido de integração?", "CN-PI", 1))].

regra ncon18
    se [resposta("Em que estado se encontra o último pedido de integração?", "Em curso")]
    entao [cria_facto(sugestao("Aguardar o término do Processo de Integração de Vouchers.", 1))].

regra ncon19
    se [sugestao_ack("Aguardar o término do Processo de Integração de Vouchers.")]
    entao [cria_facto(pergunta("Em que estado se encontra o último pedido de integração?", "CN-PI", 1))].

regra ncon20
    se [resposta("Em que estado se encontra o último pedido de integração?", "Concluído")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Giftcard novamente.", "RNR", 1))].

regra ncon21
    se [resposta("Pedir à loja para tentar utilizar o Giftcard novamente.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncon22
    se [resposta("Pedir à loja para tentar utilizar o Giftcard novamente.", "Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncon23
    se [resposta("Em que estado se encontra o último pedido de integração?", "Falhado")]
    entao [cria_facto(pergunta("Reprocessar Integração de Giftcards via Airflow.", "CN-Airflow", 1))].

regra ncon24
    se [resposta("Reprocessar Integração de Giftcards via Airflow.", "Integração bem sucedida")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Giftcard novamente.", "RNR", 1))].

regra ncon25
    se [resposta("Reprocessar Integração de Giftcards via Airflow.", "Reprocessamento gerou alerta")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



% NC
regra ncnc1
    se [resposta("De que tipo é a Nota de Crédito?","NC")]
    entao [cria_facto(sugestao("Pesquisar pelo Voucher, através do campo 'voucher_number', na Tabela 'vouchers' da BD 'A'.", 1))].

regra ncnc2
    se [sugestao_ack("Pesquisar pelo Voucher, através do campo 'voucher_number', na Tabela 'vouchers' da BD 'A'.")]
    entao [cria_facto(pergunta("A pesquisa por 'voucher_number' retornou algum resultado?", "SN", 1))].

regra ncnc3
    se [resposta("A pesquisa por 'voucher_number' retornou algum resultado?", "Sim")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", 1))].

regra ncnc4
    se [resposta("A pesquisa por 'voucher_number' retornou algum resultado?", "Não")]
    entao [cria_facto(sugestao("Consultar a dashboard das execuções dos Pedidos de Integração de Vouchers, no Kibana.", 1))].

regra ncnc5
    se [sugestao_ack("Consultar a dashboard das execuções dos Pedidos de Integração de Vouchers, no Kibana.")]
    entao [cria_facto(pergunta("Existem pedidos de integração de Vouchers com erros?", "SN", 1))].

regra ncnc6
    se [resposta("Existem pedidos de integração de Vouchers com erros?", "Sim")]
    entao [cria_facto(pergunta("Reprocessar Integração de Vouchers via Airflow.", "CN-Airflow", 1))].

regra ncnc7
    se [resposta("Reprocessar Integração de Vouchers via Airflow.", "Integração bem sucedida")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", 1))].

regra ncnc8
    se [resposta("Reprocessar Integração de Vouchers via Airflow.", "Reprocessamento gerou alerta")]
    entao [cria_facto(sugestao("Criar Voucher manualmente via Postman.", 1))].

regra ncnc9
    se [sugestao_ack("Criar Voucher manualmente via Postman.")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", 1))].

regra ncnc10
    se [resposta("Existem pedidos de integração de Vouchers com erros?", "Não")]
    entao [cria_facto(pergunta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "SN", 1))].

regra ncnc11
    se [resposta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra ncnc12
    se [resposta("Existem erros na queue 'voucher_errors', no RabbitMQ?", "Não")]
    entao [cria_facto(sugestao("Aguardar cerca de 3 minutos.", 1))].

regra ncnc13
    se [sugestao_ack("Aguardar cerca de 3 minutos.")]
    entao [cria_facto(pergunta("Pedir à loja para tentar utilizar o Voucher novamente.", "RNR", 1))].

regra ncnc14
    se [resposta("Pedir à loja para tentar utilizar o Voucher novamente.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra ncnc15
    se [resposta("Pedir à loja para tentar utilizar o Voucher novamente.", "Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



% NC
regra ncesp1
    se [resposta("De que tipo é a Nota de Crédito?","ESP")]
    entao [cria_facto(conclusao("Informar a loja que devem pesquisar pelo número do voucher, removendo o '-', na opção 'Vale Recebido'."))].