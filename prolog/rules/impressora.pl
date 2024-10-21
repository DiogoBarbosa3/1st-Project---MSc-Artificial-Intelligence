regra i01
    se [resposta("Qual é o problema?","Impressora não imprime/funciona")]
    entao [cria_facto(pergunta("A luz da impressora está ligada?", 2, 1))].

regra i02
    se [resposta("Qual é o problema?","Luz da impressora está apagada")]
    entao [cria_facto(pergunta("Garantir que está ligada à corrente, com o transformador bem conectado. Resolveu?", 2, 1))].

regra i1
    se [resposta("A luz da impressora está ligada?","Sim")]
    entao [cria_facto(pergunta("A impressora tem papel?", 2, 1))].

regra i2
    se [resposta("A luz da impressora está ligada?","Não")]
    entao [cria_facto(pergunta("Garantir que está ligada à corrente, com o transformador bem conectado. Resolveu?", 2, 1))].

regra i3
    se [resposta("Garantir que está ligada à corrente, com o transformador bem conectado. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i4
    se [resposta("Garantir que está ligada à corrente, com o transformador bem conectado. Resolveu?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra i5
    se [resposta("A impressora tem papel?","Sim")]
    entao [cria_facto(pergunta("O papel está bem colocado?", 2, 1))].

regra i6
    se [resposta("A impressora tem papel?","Não")]
    entao [cria_facto(pergunta("Colocar novo rolo de papel. Resolveu?", 2, 1))].

regra i7
    se [resposta("Colocar novo rolo de papel. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i8
    se [resposta("Colocar novo rolo de papel. Resolveu?","Não")]
    entao [cria_facto(pergunta("Desligar e ligar a impressora (esperar 10 segundos com a impressora desligada). Resolveu?", 2, 1))].

regra i9
    se [resposta("O papel está bem colocado?","Sim")]
    entao [cria_facto(pergunta("Desligar e ligar a impressora (esperar 10 segundos com a impressora desligada). Resolveu?", 2, 1))].

regra i10
    se [resposta("O papel está bem colocado?","Não")]
    entao [cria_facto(pergunta("Colocar o rolo de papel corretamente. Resolveu?", 2, 1))].

regra i11
    se [resposta("Colocar o rolo de papel corretamente. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i12
    se [resposta("Colocar o rolo de papel corretamente. Resolveu?","Não")]
    entao [cria_facto(pergunta("Desligar e ligar a impressora (esperar 10 segundos com a impressora desligada). Resolveu?", 2, 1))].

regra i13
    se [resposta("Desligar e ligar a impressora (esperar 10 segundos com a impressora desligada). Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i14
    se [resposta("Desligar e ligar a impressora (esperar 10 segundos com a impressora desligada). Resolveu?","Não")]
    entao [cria_facto(pergunta("Cabos estão bem ligados atrás da impressora?", 2, 1))].

regra i15
    se [resposta("Cabos estão bem ligados atrás da impressora?","Sim")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", 2, 1))].

regra i16
    se [resposta("Cabos estão bem ligados atrás da impressora?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos atrás da impressora. Resolveu?", 2, 1))].
    
regra i17
    se [resposta("Ligar os cabos atrás da impressora. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i18
    se [resposta("Ligar os cabos atrás da impressora. Resolveu?","Não")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", 2, 1))].

regra i19
    se [resposta("O Ipad está a carregar?","Sim")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre elas?", 2, 1))].

regra i20
    se [resposta("O Ipad está a carregar?","Não")]
    entao [cria_facto(pergunta("Ligar o cabo entre o Ipad e a impressora. Resolveu?", 2, 1))].

regra i21 
    se [resposta("Ligar o cabo entre o Ipad e a impressora. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i22 
    se [resposta("Ligar o cabo entre o Ipad e a impressora. Resolveu?","Não")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre elas?", 2, 1))].

regra i23
    se [resposta("A impressora e o POS têm ligação entre elas?","Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].

regra i24
    se [resposta("A impressora e o POS têm ligação entre elas?","Não")]
    entao [cria_facto(pergunta("Reconfigurar a ligação entre os dois segundo o manual de reconfiguração. Resolveu?", 2, 1))].

regra i25
    se [resposta("Reconfigurar a ligação entre os dois segundo o manual de reconfiguração. Resolveu?","Sim")]
    entao [cria_facto(conclusao("Caso Resolvido"))].

regra i26
    se [resposta("Reconfigurar a ligação entre os dois segundo o manual de reconfiguração. Resolveu?","Não")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos"))].
