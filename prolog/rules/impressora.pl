regra i01
    se [resposta("Qual é o problema?","Impressora não imprime/funciona")]
    entao [cria_facto(pergunta("A luz da impressora está ligada?", "SN", "I01"))].

regra i02
    se [resposta("Qual é o problema?","A luz da impressora está apagada")]
    entao [cria_facto(pergunta("A impressora está ligada à corrente, com o transformador bem conectado?", "SN", "I02"))].

regra i1
    se [resposta("A luz da impressora está ligada?","Sim")]
    entao [cria_facto(pergunta("A impressora tem papel?", "SN", "I1"))].

regra i2
    se [resposta("A impressora tem papel?","Sim")]
    entao [cria_facto(pergunta("O rolo de papel está bem colocado?", "SN", "I2"))].

regra i3
    se [resposta("A impressora tem papel?","Não")]
    entao [cria_facto(pergunta("Colocar novo rolo de papel na impressora.", "RNR", "I3"))].

regra i4
    se [resposta("Colocar novo rolo de papel na impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i5
    se [resposta("Colocar novo rolo de papel na impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", "I5"))].

regra i6
    se [resposta("O rolo de papel está bem colocado?","Sim")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", "I6"))].

regra i7
    se [resposta("O rolo de papel está bem colocado?","Não")]
    entao [cria_facto(pergunta("Colocar o rolo de papel na impressora corretamente.", "RNR", "I7"))].

regra i8
    se [resposta("Colocar o rolo de papel na impressora corretamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i9
    se [resposta("Colocar o rolo de papel na impressora corretamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Desligar, aguardar 10 segundos e ligar novamente.", "RNR", "I9"))].

regra i10
    se [resposta("Desligar, aguardar 10 segundos e ligar novamente.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i11
    se [resposta("Desligar, aguardar 10 segundos e ligar novamente.","Não Resolveu")]
    entao [cria_facto(pergunta("Os cabos estão bem ligados atrás da impressora?", "SN", "I11"))].

regra i12
    se [resposta("Os cabos estão bem ligados atrás da impressora?","Sim")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", "SN", "I12"))].

regra i13
    se [resposta("Os cabos estão bem ligados atrás da impressora?","Não")]
    entao [cria_facto(pergunta("Ligar os cabos corretamente atrás da impressora.", "RNR", "I13"))].

regra i14
    se [resposta("Ligar os cabos corretamente atrás da impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i15
    se [resposta("Ligar os cabos corretamente atrás da impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("O Ipad está a carregar?", "SN", "I15"))].

regra i16
    se [resposta("O Ipad está a carregar?","Não")]
    entao [cria_facto(pergunta("Ligar o cabo entre o Ipad e a impressora.", "RNR", "I16"))].

regra i17
    se [resposta("Ligar o cabo entre o Ipad e a impressora.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i18
    se [resposta("Ligar o cabo entre o Ipad e a impressora.","Não Resolveu")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre eles?", "SN", "I18"))].

regra i19
    se [resposta("O Ipad está a carregar?","Sim")]
    entao [cria_facto(pergunta("A impressora e o POS têm ligação entre eles?", "SN", "I19"))].

regra i20
    se [resposta("A impressora e o POS têm ligação entre eles?","Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i21
    se [resposta("A impressora e o POS têm ligação entre eles?","Não")]
    entao [cria_facto(pergunta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.", "RNR", "I21"))].

regra i22
    se [resposta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i23
    se [resposta("Reconfigurar a ligação entre os dois, segundo o manual de reconfiguração.","Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i24
    se [resposta("A luz da impressora está ligada?","Não")]
    entao [cria_facto(pergunta("A impressora está ligada à corrente, com o transformador bem conectado?", "SN", "I24"))].

regra i25
    se [resposta("A impressora está ligada à corrente, com o transformador bem conectado?","Sim")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].

regra i26
    se [resposta("A impressora está ligada à corrente, com o transformador bem conectado?","Não")]
    entao [cria_facto(pergunta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.", "RNR", "I26"))].

regra i27
    se [resposta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.","Resolveu")]
    entao [cria_facto(conclusao("Caso Resolvido."))].

regra i28
    se [resposta("Ligar a impressora à corrente e garantir que o transformador esta bem conectado.","Não Resolveu")]
    entao [cria_facto(conclusao("Entrar em contacto com a equipa de peritos."))].



explicacao_porque("I01", "Se a luz da impressora estiver apagada, ela certamente não está ligada nem pronta para imprimir.").
explicacao_porque("I02", "Cabos de conexão incorretamente ligados impedem a impressora de ligar e imprimir.").

explicacao_porque("I1", "A falta de papel impede a impressora de realizar impressões.").
explicacao_porque("I2", "Um rolo de papel mal colocado impossibilita a impressão.").
explicacao_porque("I3", "A verificação da colocação correta do rolo de papel permite retomar a funcionalidade de impressão.").
explicacao_porque("I5", "Muitos problemas de hardware e software resolvem-se com um simples reinício, pois isto limpa a cache e reinicia o sistema.").
explicacao_porque("I6", "Diversas falhas de hardware e software são resolvidas com um reinício, uma vez que isto limpa a cache e renova o sistema.").
explicacao_porque("I7", "A confirmação de que o rolo de papel está bem colocado permite retomar a impressão.").
explicacao_porque("I9", "Reiniciar frequentemente resolve problemas de hardware e software, pois a cache é limpa e o sistema renova-se.").
explicacao_porque("I11", "Dispositivos como o scanner e o iPad conectam-se na parte traseira da impressora; uma conexão inadequada impede a impressora de imprimir.").
explicacao_porque("I12", "O iPad carrega continuamente enquanto ligado à impressora; se não estiver a carregar, significa que não há conexão entre os dois dispositivos, impedindo a impressão.").
explicacao_porque("I13", "Dispositivos como o scanner e o iPad conectam-se na parte traseira da impressora; uma conexão incorreta impede a impressão.").
explicacao_porque("I15", "O iPad carrega enquanto conectado à impressora. Se não houver carga, isso indica uma falta de conexão, e portanto, a informação não será transferida, impossibilitando a impressão.").
explicacao_porque("I16", "Verificar se o iPad está corretamente conectado à impressora possibilita o restabelecimento da impressão.").
explicacao_porque("I18", "A impressora precisa ser configurada no sistema POS para permitir a transferência de informação.").
explicacao_porque("I19", "Configurar a impressora no sistema POS permite a comunicação para impressão.").
explicacao_porque("I21", "A configuração da impressora dentro do sistema POS é necessária para viabilizar a transferência de informação.").
explicacao_porque("I24", "Cabos mal conectados impossibilitam que a impressora ligue e imprima.").
explicacao_porque("I26", "A verificação das conexões dos cabos da impressora possibilita o restabelecimento da impressão.").
