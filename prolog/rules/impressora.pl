regra i01
    se [resposta("Qual é o problema?","Impressora não imprime/funciona")]
    entao [cria_facto(pergunta("A luz da impressora está ligada?", "SN", 1))].

regra i02
    se [resposta("Qual é o problema?","Luz da impressora está apagada")]
    entao [cria_facto(pergunta("Garantir que está ligada à corrente, com o transformador bem conectado. Resolveu?", "SN", 1))].

regra i1
    se [resposta("A luz da impressora está ligada?","Sim")]
    entao [cria_facto(pergunta("A impressora tem papel?", "SN", 1))].

regra i2
    se [resposta("A impressora tem papel?","Sim")]
    entao [cria_facto(pergunta("O rolo de papel está bem colocado?", "SN", 1))].

regra i3
    se [resposta("A impressora tem papel?","Não")]
    entao [cria_facto(pergunta("Colocar novo rolo de papel na impressora.", "RNR", 1))].

regra i4
    se [resposta("Colocar novo rolo de papel na impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i5
    se [resposta("Colocar novo rolo de papel na impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", 1))].

regra i6
    se [resposta("O rolo de papel está bem colocado?","Sim")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", 1))].
