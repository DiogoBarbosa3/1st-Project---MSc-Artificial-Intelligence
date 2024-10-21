% Ficheiros auxiliares
:- [scanner].
:- [funcionario_venda].
:- [impressora].
:- [lista_preco].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, [% Scanner
                    "Scanner não lê artigo", 
                    "Scanner não funciona", 
                    % Funcionário
                    "Funcionário, associado a uma venda, não é reconhecido pelo sistema", 
                    "Não é possível efetuar devolução, sistema não reconhece funcionário",
                    % Impressora
                    "Impressora não imprime/funciona",
                    "Luz da impressora apagada",
                    % ListaPreço
                    "Preço de produto em loja diferente do sistema"
                    ]).
opcoes_resposta(2, ["Sim", "Não"]).

% explicacao_porque(Numero, Explicacao)
explicacao_porque(1, "É necessário associar um problema a um tema para serem determinados os passos a seguir.").

% facto(Numero, Pergunta/Conclusao/Sugestao/Sugestao_ACK)
facto(1, pergunta("Qual é o problema?", 1, 1)).