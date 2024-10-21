regra p01
    se [resposta("Qual é o problema?","Preço de produto em loja diferente do sistema")]
    entao [cria_facto(pergunta("O Produto possui alguma campanha de desconto associada no backoffice do POS (Point-of-Sale)?", 2, 1))].

regra p1
    se [resposta("O Produto possui alguma campanha de desconto associada no backoffice do POS (Point-of-Sale)?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra p2
    se [resposta("O Produto possui alguma campanha de desconto associada no backoffice do POS (Point-of-Sale)?","Sim")]
    entao [cria_facto(pergunta("O prazo de validade da campanha está definido corretamente?", 2, 1))].

regra p3
    se [resposta("O prazo de validade da campanha está definido corretamente?","Sim")]
    entao [cria_facto(pergunta("A campanha é do tipo 'privada'?", 2, 1))].

regra p4
    se [resposta("O prazo de validade da campanha está definido corretamente?","Não")]
    entao [cria_facto(sugestao("Realizar o update na tabela 'price_list' na DB do cliente para corrigir o prazo de validade. Após isto, executar processo de integração de produtos, DAG PRODUCT-GROUP", 1))].

regra p5
    se [sugestao_ack("Realizar o update na tabela 'price_list' na DB do cliente para corrigir o prazo de validade. Após isto, executar processo de integração de produtos, DAG PRODUCT-GROUP")]
    entao [cria_facto(pergunta("A campanha é do tipo 'privada'?", 2, 1))].

regra p6
    se [resposta("A campanha é do tipo 'privada'?","Sim")]
    entao [cria_facto(pergunta("A password associada à campanha é 'PWD'?", 2, 1))].

regra p7
    se [resposta("A campanha é do tipo 'privada'?","Não")]
    entao [cria_facto(pergunta("Usando o Stored Procedure 'check_product_integration', o nº de produtos associados à campanha é igual à DB do cliente?", 2, 1))].

regra p8
    se [resposta("A password associada à campanha é 'PWD'?","Sim")]
    entao [cria_facto(pergunta("Usando o Stored Procedure 'check_product_integration', o nº de produtos associados à campanha é igual à DB do cliente?", 2, 1))].    

regra p9
    se [resposta("A password associada à campanha é 'PWD'?","Não")]
    entao [cria_facto(sugestao("Realizar o update na tabela 'price_list' na DB do cliente para corrigir a password. Após isto, executar processo de integração de produtos, DAG PRODUCT-GROUP", 1))].

regra p10
    se [sugestao_ack("Realizar o update na tabela 'price_list' na DB do cliente para corrigir a password. Após isto, executar processo de integração de produtos, DAG PRODUCT-GROUP")]
    entao [cria_facto(pergunta("Usando o Stored Procedure 'check_product_integration', o nº de produtos associados à campanha é igual à DB do cliente?", 2, 1))].

regra p11
    se [resposta("Usando o Stored Procedure 'check_product_integration', o nº de produtos associados à campanha é igual à DB do cliente?","Sim")]
    entao [cria_facto(conclusao("Caso resolvido"))].

regra p12
    se [resposta("Usando o Stored Procedure 'check_product_integration', o nº de produtos associados à campanha é igual à DB do cliente?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].
