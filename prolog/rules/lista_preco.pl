regra p01
    se [resposta("Qual é o problema?","Preço do produto em loja diferente do sistema")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", 1))].

regra p02
    se [resposta("Qual é o problema?","Produto não está em desconto no sistema")]
    entao [cria_facto(pergunta("O Produto tem campanhas de desconto associadas no backoffice do POS?", "SN", 1))].

regra p1
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra p2
    se [resposta("O Produto tem campanhas de desconto associadas no backoffice do POS?","Sim")]
    entao [cria_facto(pergunta("O prazo de validade da campanha é o expectável?", "SN", 1))].

regra p3
    se [resposta("O prazo de validade da campanha é o expectável?","Sim")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", 1))].

regra p4
    se [resposta("O prazo de validade da campanha é o expectável?","Não")]
    entao [cria_facto(sugestao("Executar o update na tabela price_list, na DB do cliente, para alterar o prazo.", 1))].

regra p5
    se [sugestao_ack("Executar o update na tabela price_list, na DB do cliente, para alterar o prazo.")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.", 1))].

regra p6
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.") e
        sugestao_ack("Executar o update na tabela price_list, na DB do cliente, para alterar o prazo.")]
    entao [cria_facto(pergunta("A campanha é do tipo: 'privada'?", "SN", 1))].

regra p7
    se [resposta("A campanha é do tipo: 'privada'?","Sim")]
    entao [cria_facto(pergunta("A password associada à campanha é 'PWD'?", "SN", 1))].

regra p8
    se [resposta("A campanha é do tipo: 'privada'?","Não")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.",1))].

regra p9
    se [resposta("A password associada à campanha é 'PWD'?","Sim")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.",1))].

regra p10
    se [resposta("A password associada à campanha é 'PWD'?","Não")]
    entao [cria_facto(sugestao("Atuallizar a password e exectuar um update na tabela 'price_lists', na DB do cliente.", 1))].

regra p11
    se [sugestao_ack("Atuallizar a password e exectuar um update na tabela 'price_lists', na DB do cliente.")]
    entao [cria_facto(sugestao("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.", 1))].

regra p12
    se [sugestao_ack("Criar um Pedido de Integração de Produtos, através da DAG 'PRODUCT-GROUP'.") e
        sugestao_ack("Atuallizar a password e exectuar um update na tabela 'price_lists', na DB do cliente.")]
    entao [cria_facto(sugestao("Executar o Stored Procedure (SP) 'check_product_integration'.",1))].

regra p13
    se [sugestao_ack("Executar o Stored Procedure (SP) 'check_product_integration'.")]
    entao [cria_facto(pergunta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na DB do cliente?", "SN", 1))].

regra p14
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na DB do cliente?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra p15
    se [resposta("O resultado do SP indica que o nº de produtos associados à campanha é igual ao nº de produtos presentes na DB do cliente?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].
