regra p01
    se [resposta("Qual é o problema?","Preço do produto em loja diferente do sistema")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", "P01"))].

regra p02
    se [resposta("Qual é o problema?","Produto não está em desconto no sistema")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", "P02"))].

regra p1
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra p2
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Sim")]
    entao [cria_facto(pergunta("O prazo de validade da campanha é o expectável?", "SN", "P2"))].

regra p3
    se [resposta("O prazo de validade da campanha é o expectável?","Sim")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", "P3"))].

regra p4
    se [resposta("O prazo de validade da campanha é o expectável?","Não")]
    entao [cria_facto(sugestao("Executar o update na Tabela 'price_list', na BD do cliente, para alterar o prazo.", "P4"))].

regra p5
    se [sugestao_ack("Executar o update na Tabela 'price_list', na BD do cliente, para alterar o prazo.")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.", "P5"))].

regra p6
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.") e
        sugestao_ack("Executar o update na Tabela 'price_list', na BD do cliente, para alterar o prazo.")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", "P6"))].

regra p7
    se [resposta("A campanha é do tipo: 'privada'?","Sim")]
    entao [cria_facto(pergunta("A password associada à campanha é 'PWD'?", "SN", "P7"))].

regra p8
    se [resposta("A campanha é do tipo: 'privada'?","Não")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P8"))].

regra p9
    se [resposta("A password associada à campanha é 'PWD'?","Sim")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P9"))].

regra p10
    se [resposta("A password associada à campanha é 'PWD'?","Não")]
    entao [cria_facto(sugestao("Atuallizar a password e exectuar um update na Tabela 'price_list', na BD do cliente.", "P10"))].

regra p11
    se [sugestao_ack("Atuallizar a password e exectuar um update na Tabela 'price_list', na BD do cliente.")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.", "P11"))].

regra p12
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.") e
        sugestao_ack("Atuallizar a password e exectuar um update na Tabela 'price_list', na BD do cliente.")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.","P12"))].

regra p13
    se [sugestao_ack("Executar o Stored Procedure (SP) 'check_product_integration'.")]
    entao [cria_facto(pergunta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?", "SN", "P13"))].

regra p14
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra p15
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na BD do cliente?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



explicacao_porque("P01", "É necessário verificar se o produto possui alguma campanha associada, pois, caso não tenha, o produto não estará em promoção.").
explicacao_porque("P02", "É necessário verificar se o produto possui alguma campanha associada, pois, caso não tenha, o produto não estará em promoção.").

explicacao_porque("P2", "Caso o prazo de validade da campanha não esteja definido ou não seja o esperado, é importante corrigir essa informação.").
explicacao_porque("P3", "É essencial identificar o tipo de campanha, pois as regras variam de acordo com o tipo.").
explicacao_porque("P4", "Realizar a atualização para garantir que o prazo de validade está correto.").
explicacao_porque("P5", "Após ajustar uma campanha, deve-se criar um pedido de integração para assegurar que as mudanças sejam refletidas nos sistemas envolvidos.").
explicacao_porque("P6", "É fundamental entender o tipo de campanha, pois as regras aplicáveis variam conforme o tipo.").
explicacao_porque("P7", "Para campanhas do tipo 'privada', a senha deve ser sempre 'PWD', caso contrário, poderão ocorrer problemas.").
explicacao_porque("P8", "Executar o procedimento para verificar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P9", "Executar o procedimento para verificar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P10", "Assegurar que a senha é 'PWD'.").
explicacao_porque("P11", "Após ajustar a campanha, é necessário criar um pedido de integração para garantir que as alterações sejam refletidas nos sistemas envolvidos.").
explicacao_porque("P12", "Executar o procedimento para confirmar se a campanha foi corretamente aplicada aos produtos esperados.").
explicacao_porque("P13", "Esta verificação permite entender o resultado da ação anterior.").