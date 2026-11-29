# Restrições

O script `sql/01-schema.sql` roda depois do `sql/00-base-fornecida.sql` e começa com `PRAGMA foreign_keys = ON;`.

## Chaves

- Todas as tabelas têm chave primária. A `Mensalidade` tem chave composta (`idContrato`, `Competencia`).

## CHECK

- Placa com 7 caracteres.
- `ValorHora`, `ValorMensal` e `Capacidade` maiores que zero, e `ValorPagamento` maior ou igual a zero.
- `DataFim` não pode ser anterior a `DataInicio` (em `Tarifa` e `Contrato`).
- `Competencia` no formato `AAAA-MM`.
- Na `Estadia`, saída e hora de saída preenchidas juntas, e saída depois da entrada.
- `FormaPagamento` só pode ser Dinheiro, Débito, Crédito ou PIX.

## UNIQUE

- `Cliente.CPF_CNPJ` e `Funcionario.CPF`.
- `Tarifa.DataInicio`.
- `LojaConveniada.Nome`.
- `Pagamento.idEstadia`: cada estadia tem no máximo um pagamento.

## DEFAULT

- Data e hora de entrada da `Estadia` e data e hora da `Ocorrencia`: valem o momento atual.
- `Ocorrencia.Tipo`: vale `'Outros'`.

## O que o banco não bloqueia

Duas estadias abertas da mesma placa e contratos sobrepostos do mesmo veículo não são impedidos pelo banco. As consultas 16 e 17 verificam essas regras e devem retornar vazio.
