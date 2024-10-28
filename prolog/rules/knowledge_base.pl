% Ficheiros auxiliares
:- [scanner].
:- [funcionario_venda].
:- [impressora].
:- [lista_preco].
:- [nota_de_credito].

% opcoes_resposta(Numero, [Opcoes])
opcoes_resposta("OPI", [
                    % Impressora
                    "A luz da impressora está apagada",
                    % Funcionário
                    "Funcionário, associado a uma venda, não é reconhecido pelo sistema",
                    % Nota de crédito
                    "Geração de código de barras para Vale/Voucher",
                    "Giftcard '94XONX' não encontrado",
                    % Impressora
                    "Impressora não imprime/funciona",
                    % Funcionário
                    "Não é possível efetuar devolução, o sistema não reconhece o funcionário",
                    % Nota de crédito
                    "Não é possível utilizar Vale/Voucher",
                    % ListaPreço
                    "Preço do produto em loja diferente do sistema",
                    "Produto não está em desconto no sistema",
                    % Scanner
                    "Scanner não lê artigo",
                    "Scanner não funciona",
                    % Nota de Credito
                    "Vale/Voucher não entrou no sistema"
                    ]).
opcoes_resposta("SN", ["Sim", "Não"]).
opcoes_resposta("RNR", ["Resolveu", "Não Resolveu"]).

% explicacao_porque(Numero, Explicacao)
explicacao_porque(1, "Quando não é possível resolver um tema, é necessário entrar em contato com um membro da equipa de peritos.").

% facto(Numero, Pergunta/Conclusao/Sugestao/Sugestao_ACK)
facto(1, pergunta("Qual é o problema?", "OPI", 1)).