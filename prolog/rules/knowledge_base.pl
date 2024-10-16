% Ficheiros auxiliares
:- [scanner].
:- [funcionario_venda].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, [%%Scanner
                    "Scanner não lê artigo", 
                    "Scanner não funciona", 
                    %%
                    "Funcionário, associado a uma venda, não reconhecido pelo sistema", 
                    "Não consegue efetuar devolução, sistema não reconhece funcionário",
                    %%Impressora
                    "Impressora não imprime/funciona",
                    "Luz da impressora apagada"
                    ]).
opcoes_resposta(2, ["Sim", "Não"]).

% facto(Numero, Pergunta/Conclusao)
facto(1, pergunta("Qual é o problema?", 1)).