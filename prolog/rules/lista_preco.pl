opcoes_resposta("P-Campanha", ["Campanha Válida", "Campanha Expirada"]).

regra p01
    se [resposta("Qual é o problema?","Preço do produto em loja diferente do sistema")]
    entao [cria_facto(pergunta("Foi efetuada uma sincronização do sistema POS?", "SN", "P01"))].

regra p02
    se [resposta("Qual é o problema?","Produto não está em desconto no sistema")]
    entao [cria_facto(pergunta("Foi efetuada uma sincronização do sistema POS?", "SN", "P02"))].

regra p1
    se [resposta("Foi efetuada uma sincronização do sistema POS?", "Não")]
    entao [cria_facto(pergunta("Solicitar sincronização do sistema POS.", "RNR", "P1"))].

regra p2
    se [resposta("Solicitar sincronização do sistema POS.", "Não Resolveu")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", "P2"))].

regra p3
    se [resposta("Solicitar sincronização do sistema POS.", "Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra p4
    se [resposta("Foi efetuada uma sincronização do sistema POS?","Sim")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", "P4"))].

regra p5
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra p6
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Sim")]
    entao [cria_facto(pergunta("O prazo de validade da campanha é o expectável?", "SN", "P6"))].

regra p7
    se [resposta("O prazo de validade da campanha é o expectável?","Sim")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", "P7"))].

regra p8
    se [resposta("O prazo de validade da campanha é o expectável?","Não")]
    entao [cria_facto(pergunta("Entrar em contacto com o suporte do cliente para obter esclarecimento.", "P-Campanha", "P8"))].

regra p9
    se [resposta("Entrar em contacto com o suporte do cliente para obter esclarecimento.","Campanha Expirada")]
    entao [cria_facto(sugestao("Informar a loja de que a campanha já expirou.", "P9"))].

regra p10
    se [sugestao_ack("Informar a loja de que a campanha já expirou.")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra p11
    se [resposta("Entrar em contacto com o suporte do cliente para obter esclarecimento.", "Campanha Válida")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-EXPIRATION'.", "P11"))].

regra p12
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-EXPIRATION'.")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", "P12"))].

regra p13
    se [resposta("A campanha é do tipo: 'privada'?","Sim")]
    entao [cria_facto(pergunta("A password associada à campanha é 'PWD'?", "SN", "P13"))].

regra p14
    se [resposta("A campanha é do tipo: 'privada'?","Não")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P14"))].

regra p15
    se [resposta("A password associada à campanha é 'PWD'?","Sim")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P15"))].

regra p16
    se [resposta("A password associada à campanha é 'PWD'?","Não")]
    entao [cria_facto(sugestao("Solicitar alteração de password ao suporte do cliente.", "P16"))].

regra p17
    se [sugestao_ack("Solicitar alteração de password ao suporte do cliente.")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-PASSWORD'.", "P17"))].

regra p18
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-PASSWORD'.")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P18"))].

regra p19
    se [sugestao_ack("Executar o Stored Procedure (SP) 'check_product_integration'.")]
    entao [cria_facto(pergunta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?", "SN", "P19"))].

regra p20
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?","Sim")]
    entao [cria_facto(sugestao("Solicitar sincronização do sistema POS.","P20"))].

regra p21
    se [sugestao_ack("Solicitar sincronização do sistema POS.")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra p22
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?","Não")]
    entao [cria_facto(sugestao("Determinar quais os produtos que não estão disponíveis na campanha.","P22"))].

regra p23
    se [sugestao_ack("Determinar quais os produtos que não estão disponíveis na campanha.")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



explicacao_porque("P01", "É relevante perguntar se os colaboradores realizaram uma sicronização do sistema POS, pois esta ação atualiza a informação do sistema. Caso a mesma não seja feita, a campanha poderá não estar atualizada.").
explicacao_porque("P02", "É relevante perguntar se os colaboradores realizaram uma sicronização do sistema POS, pois esta ação atualiza a informação do sistema. Caso a mesma não seja feita, a campanha poderá não estar atualizada.").

explicacao_porque("P1", "É relevante perguntar se os colaboradores realizaram uma sicronização do sistema POS, pois esta ação atualiza a informação do sistema. Caso a mesma não seja feita, a campanha poderá não estar atualizada.").
explicacao_porque("P2", "É necessário verificar se o produto possui alguma campanha associada, pois, caso não tenha, o produto não estará em promoção.").
explicacao_porque("P4", "É necessário verificar se o produto possui alguma campanha associada, pois, caso não tenha, o produto não estará em promoção.").
explicacao_porque("P6", "Caso o prazo de validade da campanha não esteja definido ou não seja o esperado, é necessário corrigir essa informação.").
explicacao_porque("P7", "É essencial identificar o tipo de campanha, pois as regras variam de acordo com o tipo.").
explicacao_porque("P8", "É necessário entrar em contacto com o cliente para perceber se a campanha se encontra válida ou já expirou.").
explicacao_porque("P9", "Concluiu-se que a campanha está expirada. Devemos informar a loja.").
explicacao_porque("P11", "Após a alteração da campanha por parte do cliente, deve ser criado um pedido de integração para assegurar que as mudanças sejam refletidas nos sistemas envolvidos.").
explicacao_porque("P12", "É essencial identificar o tipo de campanha, pois as regras variam de acordo com o tipo.").
explicacao_porque("P13", "Para campanhas do tipo 'privada', a password deve ser sempre 'PWD'.").
explicacao_porque("P14", "Executar o procedimento para verificar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P15", "Executar o procedimento para verificar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P16", "Assegurar que a password é 'PWD'.").
explicacao_porque("P17", "Após a alteração da campanha por parte do cliente, deve ser criado um pedido de integração para assegurar que as mudanças sejam refletidas nos sistemas envolvidos.").
explicacao_porque("P18", "Executar o procedimento para verificar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P19", "Esta verificação permite entender o resultado da ação anterior.").
explicacao_porque("P20", "Devemos solicitar que os colaboradores realizem uma sincronização do sistema POS para que a alteração seja refletida.").
explicacao_porque("P22", "Devemos identificar todos os produtos cujo o preço esteja incorreto para que o possamos reportar aos peritos.").