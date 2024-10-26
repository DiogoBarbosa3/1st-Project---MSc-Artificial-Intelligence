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

regra i7
    se [resposta("O rolo de papel está bem colocado?","Não")]
    entao [cria_facto(pergunta("Colocar o rolo de papel na impressora corretamente.", "RNR", 1))].

regra i8
    se [resposta("Colocar o rolo de papel na impressora corretamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i9
    se [resposta("Colocar o rolo de papel na impressora corretamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", 1))].

regra i10
    se [resposta("Desligar, aguardar 10 segundos e ligar novamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i11
    se [resposta("Desligar, aguardar 10 segundos e ligar novamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Os cabos estão bem ligados atrás da impressora?", "SN", 1))].

regra i12
    se [resposta("Os cabos estão bem ligados atrás da impressora?","Sim")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", "SN", 1))].

regra i13
    se [resposta("Os cabos estão bem ligados atrás da impressora?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos corretamente atrás da impressora.", "RNR", 1))].

regra i14
    se [resposta("Ligar os cabos corretamente atrás da impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i15
    se [resposta("Ligar os cabos corretamente atrás da impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", "SN", 1))].

regra i16
    se [resposta("O Ipad está a carregar?","Não")]
    entao [cria_facto(pergunta("Ligar o cabo entre o Ipad e a impressora.", "RNR", 1))].

regra i17
    se [resposta("Ligar o cabo entre o Ipad e a impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i18
    se [resposta("Ligar o cabo entre o Ipad e a impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre eles?", "SN", 1))].

regra i19
    se [resposta("O Ipad está a carregar?","Sim")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre eles?", "SN", 1))].

regra i20
    se [resposta("A impressora e o POS têm ligação entre eles?","Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i21
    se [resposta("A impressora e o POS têm ligação entre eles?","Não")]
    entao [cria_facto(pergunta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.", "RNR", 1))].

regra i22
    se [resposta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i23
    se [resposta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.","Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i24
    se [resposta("A luz da impressora está ligada?","Não")]
    entao [cria_facto(pergunta("A impressora está ligada à corrente, com o transformador bem conectado?", "SN", 1)]).

regra i25
    se [resposta("A impressora está ligada à corrente, com o transformador bem conectado?","Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i26
    se [resposta("A impressora está ligada à corrente, com o transformador bem conectado?","Não")]
    entao [cria_facto(pergunta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.", "RNR", 1))].

regra i27
    se [resposta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i28
    se [resposta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.","Não Resolveu")]
    entao [cria_facto(pergunta("Entrar em contacto com a equipa de peritos.", "RNR", 1))].