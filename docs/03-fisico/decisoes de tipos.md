
# Tipos

Banco em SQLite.

INTEGER: identificadores e capacidade.

TEXT: nomes, documentos, placa, competência, datas e horas. As datas ficam no formato AAAA-MM-DD e as horas no formato HH:MM:SS, porque o SQLite não tem tipo de data.

NUMERIC: valores em dinheiro (no lógico aparecem como FLOAT).

PlacaVeiculo e Competencia são TEXT, mesmo aparecendo como INT no diagrama lógico, por uma limitação do brModelo. A competência tem o formato AAAA-MM.
