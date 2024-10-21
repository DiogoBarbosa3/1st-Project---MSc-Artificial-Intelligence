% Ficheiros auxiliares
:- [scanner].
:- [funcionario_venda].
:- [impressora].
:- [lista_preco].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta(1, [% Funcionário
                    "Funcionário, associado a uma venda, não é reconhecido pelo sistema",
                    % Impressora
                    "Impressora não imprime/funciona",
                    "Luz da impressora apagada",
                    % Funcionário
                    "Não é possível efetuar devolução, o sistema não reconhece funcionário",
                    % ListaPreço
                    "Preço de produto em loja diferente do sistema",
                    "Produto não está em desconto no sistema",
                    % Scanner
                    "Scanner não lê artigo",
                    "Scanner não funciona"
                    ]).
opcoes_resposta(2, ["Sim", "Não"]).
opcoes_resposta(3, ["Resolveu", "Não Resolveu"]).

% explicacao_porque(Numero, Explicacao)
explicacao_porque(1, "Quando não é possível resolver um tema, é necessário entrar em contato com um membro da equipa de peritos.").

% facto(Numero, Pergunta/Conclusao/Sugestao/Sugestao_ACK)
facto(1, pergunta("Qual é o problema?", 1, 1)).