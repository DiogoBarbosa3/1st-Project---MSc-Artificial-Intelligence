regra p01
    se [resposta("Qual é o problema?","Preço Loja Diferente Do Sistema")]
    entao [cria_facto(pergunta("Produto tem campanhas de desconto associadas no backoffice do POS ?", 2, 1))].


regra p1
    se [resposta("Produto tem campanhas de desconto associadas no backoffice do POS ?","Não")]
    entao [cria_facto(conclusao("Contactar equipa do perito"))].

regra p2
    se [resposta("Produto tem campanhas de desconto associadas no backoffice do POS ?","Sim")]
    entao [cria_facto(pergunta("O prazo de validade da campanha estão corretos?", 2, 1))].

regra p2
    se [resposta("O prazo de validade da campanha estão corretos?","Sim")]
    entao [cria_facto(pergunta("Campanha é privada?", 2, 1))].

regra p3
    se [resposta("O prazo de validade da campanha estão corretos?","Não")]
    entao [cria_facto(pergunta("Realizar o update na tabela price_list na DB do cliente para alterar o prazo Executar processo de integração produto DAG PRODUCT-GROUP Campanha é privada?", 2, 1))].

regra p4
    se [resposta("Campanha é privada?","Sim")]
    entao [cria_facto(pergunta("Password é PWD?", 2, 1))].

regra p5
    se [resposta("Campanha é privada?","Não")]
    entao [cria_facto(pergunta("Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB  do cliente?", 2, 1))].

regra p6
    se [resposta("Realizar o update na tabela price_list na DB do cliente, para alterar o prazo Executar processo de integração produto DAG PRODUCT-GROUP Campanha é privada?","Sim")]
    entao [cria_facto(pergunta("Password é PWD?", 2, 1))].

regra p7
    se [resposta("Realizar o update na tabela price_list na DB do cliente, para alterar o prazo Executar processo de integração produto DAG PRODUCT-GROUP Campanha é privada?","Não")]
    entao [cria_facto(pergunta("Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB  do cliente?", 2, 1))].

regra p8
    se [resposta("Password é PWD?","Sim")]
    entao [cria_facto(pergunta("Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB  do cliente?", 2, 1))].    

regra p9
    se [resposta("Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB  do cliente?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra p10
    se [resposta("Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB  do cliente?","Não")]
    entao [cria_facto(conclusao("Contactar equipa de peritos"))].

regra p11
    se [resposta("Atualizar a password, fazer update a tabela price_lists na DB do cliente Executar processo de integração produto DAG PRODUCT-GROUP Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB do cliente?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra p11
    se [resposta("Atualizar a password, fazer update a tabela price_lists na DB do cliente Executar processo de integração produto DAG PRODUCT-GROUP Usando o Stored Procedure check_product_integration, o nº de produtos associados a campanhas é igual à DB do cliente?","Não")]
    entao [cria_facto(conclusao("Contactar equipa de peritos"))].

