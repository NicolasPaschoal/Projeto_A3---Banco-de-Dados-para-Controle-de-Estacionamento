-- As 17 consultas obrigatórias
-- Rodar depois dos scripts 00, 01 e 02. O resultado de cada uma está em comentário.

-- Consulta 1: Quais veículos estão no estacionamento agora (entrada sem saída)? Placa e horário de entrada, do mais antigo ao mais recente.
SELECT PlacaVeiculo, DataEntrada || ' ' || HoraEntrada AS Entrada
FROM Estadia
WHERE DataSaida IS NULL
ORDER BY DataEntrada, HoraEntrada;
-- Resultado (4 linhas):
-- PlacaVeiculo | Entrada
-- RAC0R74 | 2026-11-23 10:10:00
-- XME0L85 | 2026-11-23 12:35:00
-- VVS2U28 | 2026-11-23 13:12:48
-- SVE9Z64 | 2026-11-23 15:18:00

-- Consulta 2: Quais veículos cadastrados não têm cliente associado?
SELECT v.PlacaVeiculo, m.nome AS Modelo
FROM Veiculo v
JOIN modelo m ON m.cod_modelo = v.cod_modelo
WHERE v.IdCliente IS NULL
ORDER BY v.PlacaVeiculo;
-- Resultado (5 linhas):
-- PlacaVeiculo | Modelo
-- GJZ7R65 | Fastback
-- KTP6E66 | Ranger
-- SVE9Z64 | HR-V
-- UCW3H15 | 320i
-- VVS2U28 | Nivus

-- Consulta 3: Quais mensalidades ainda não foram pagas? Contrato, competência e vencimento.
SELECT IdContrato, Competencia, Vencimento
FROM Mensalidade
WHERE DataPagamento IS NULL
ORDER BY Vencimento, IdContrato;
-- Resultado (4 linhas):
-- idContrato | Competencia | Vencimento
-- 3 | 2026-10 | 2026-10-10
-- 2 | 2026-11 | 2026-11-10
-- 3 | 2026-11 | 2026-11-10
-- 4 | 2026-11 | 2026-11-10

-- Consulta 4: Qual era a tarifa por hora vigente em 05/03/2024?
SELECT ValorHora
FROM Tarifa
WHERE '2024-03-05' BETWEEN DataInicio AND COALESCE(DataFim, '9999-12-31');
-- Resultado (1 linha):
-- ValorHora
-- 8

-- Consulta 5: Quantas estadias começaram em cada dia?
SELECT DataEntrada AS Dia, COUNT(*) AS Estadias
FROM Estadia
GROUP BY DataEntrada
ORDER BY DataEntrada;
-- Resultado (24 linhas):
-- Dia | Estadias
-- 2024-03-05 | 1
-- 2025-06-10 | 1
-- 2026-08-27 | 1
-- 2026-09-09 | 1
-- 2026-10-01 | 1
-- 2026-10-04 | 1
-- 2026-10-08 | 1
-- 2026-10-09 | 1
-- 2026-10-15 | 1
-- 2026-10-20 | 1
-- 2026-10-22 | 1
-- 2026-10-23 | 2
-- 2026-10-27 | 1
-- 2026-10-30 | 1
-- 2026-10-31 | 1
-- 2026-11-03 | 2
-- 2026-11-04 | 4
-- 2026-11-07 | 1
-- 2026-11-08 | 1
-- 2026-11-10 | 1
-- 2026-11-13 | 1
-- 2026-11-15 | 1
-- 2026-11-16 | 2
-- 2026-11-23 | 4

-- Consulta 6: Quanto foi recebido em cada forma de pagamento?
SELECT FormaPagamento, SUM(ValorPagamento) AS TotalRecebido
FROM Pagamento
GROUP BY FormaPagamento
ORDER BY FormaPagamento;
-- Resultado (4 linhas):
-- FormaPagamento | TotalRecebido
-- Crédito | 270
-- Dinheiro | 212
-- Débito | 276
-- PIX | 276

-- Consulta 7: Quantas ocorrências houve de cada tipo?
SELECT Tipo, COUNT(*) AS Quantidade
FROM Ocorrencia
GROUP BY Tipo
ORDER BY Tipo;
-- Resultado (6 linhas):
-- Tipo | Quantidade
-- Alarme disparado | 6
-- Arranhão | 4
-- Objeto esquecido | 5
-- Pagamento recusado | 6
-- Perda de ticket | 4
-- Veículo mal estacionado | 5

-- Consulta 8: Qual a permanência média, em minutos, das estadias encerradas?
SELECT ROUND(AVG((strftime('%s', DataSaida || ' ' || HoraSaida)
                 - strftime('%s', DataEntrada || ' ' || HoraEntrada)) / 60.0), 1) AS PermanenciaMediaMin
FROM Estadia
WHERE DataSaida IS NOT NULL;
-- Resultado (1 linha):
-- PermanenciaMediaMin
-- 222.8

-- Consulta 9: Para cada estadia, mostrar a placa, a marca e o modelo do veículo.
SELECT e.IdEstadia, e.PlacaVeiculo, ma.nome AS Marca, mo.nome AS Modelo
FROM Estadia e
JOIN Veiculo v ON v.PlacaVeiculo = e.PlacaVeiculo
JOIN modelo mo ON mo.cod_modelo = v.cod_modelo
JOIN marca ma ON ma.cod_marca = mo.cod_marca
ORDER BY e.IdEstadia;
-- Resultado (33 linhas):
-- idEstadia | PlacaVeiculo | Marca | Modelo
-- 1 | KTP6E66 | Ford | Ranger
-- 2 | RAC0R74 | Chevrolet | Montana
-- 3 | KCP2E75 | Citroën | C4 Cactus
-- 4 | KCP2E75 | Citroën | C4 Cactus
-- 5 | RDR8J57 | Citroën | C3
-- 6 | XWR8S46 | Mercedes-Benz | GLA
-- 7 | GNA1N09 | Kia | Stonic
-- 8 | SPU0K40 | Peugeot | 208
-- 9 | FPS1X34 | Nissan | Frontier
-- 10 | SMD3P18 | Renault | Duster
-- 11 | SPU0K40 | Peugeot | 208
-- 12 | SVE9Z64 | Honda | HR-V
-- 13 | GNA1N09 | Kia | Stonic
-- 14 | RAC0R74 | Chevrolet | Montana
-- 15 | GJZ7R65 | Fiat | Fastback
-- 16 | XWR8S46 | Mercedes-Benz | GLA
-- 17 | KCP2E75 | Citroën | C4 Cactus
-- 18 | VVS2U28 | Volkswagen | Nivus
-- 19 | RDR8J57 | Citroën | C3
-- 20 | VVS2U28 | Volkswagen | Nivus
-- 21 | UCW3H15 | BMW | 320i
-- 22 | GKJ0B19 | Renault | Kwid
-- 23 | XTZ7N55 | Fiat | Argo
-- 24 | GKJ0B19 | Renault | Kwid
-- 25 | KTP6E66 | Ford | Ranger
-- 26 | UCW3H15 | BMW | 320i
-- 27 | SVE9Z64 | Honda | HR-V
-- 28 | XME0L85 | Ford | Ka
-- 29 | WBU4Y96 | Hyundai | HB20
-- 30 | RAC0R74 | Chevrolet | Montana
-- 31 | XME0L85 | Ford | Ka
-- 32 | VVS2U28 | Volkswagen | Nivus
-- 33 | SVE9Z64 | Honda | HR-V

-- Consulta 10: Listar os contratos com o nome do cliente, a placa e o modelo do veículo.
SELECT c.IdContrato, cl.Nome AS Cliente, c.PlacaVeiculo, mo.nome AS Modelo
FROM Contrato c
JOIN Cliente cl ON cl.IdCliente = c.IdCliente
JOIN Veiculo v ON v.PlacaVeiculo = c.PlacaVeiculo
JOIN modelo mo ON mo.cod_modelo = v.cod_modelo
ORDER BY c.IdContrato;
-- Resultado (4 linhas):
-- idContrato | Cliente | PlacaVeiculo | Modelo
-- 1 | Ana Souza | KCP2E75 | C4 Cactus
-- 2 | Ana Souza | KCP2E75 | C4 Cactus
-- 3 | Bruno Lima | XWR8S46 | GLA
-- 4 | Transportes Alfa Ltda | XME0L85 | Ka

-- Consulta 11: Quantas estadias cada loja conveniada vinculou, incluindo as lojas sem nenhuma?
SELECT l.idLojaConveniada, l.Nome, COUNT(e.IdEstadia) AS Estadias
FROM LojaConveniada l
LEFT JOIN Estadia e ON e.idLojaConveniada = l.idLojaConveniada
GROUP BY l.idLojaConveniada, l.Nome
ORDER BY l.idLojaConveniada;
-- Resultado (4 linhas):
-- idLojaConveniada | Nome | Estadias
-- 1 | Mercado Bom Preço | 7
-- 2 | Farmácia Saúde Total | 3
-- 3 | Padaria Pão Quente | 8
-- 4 | Livraria Páginas | 0

-- Consulta 12: Listar as ocorrências com data e hora, tipo, placa do veículo e nome do funcionário que registrou.
SELECT o.Data, o.Hora, o.Tipo, e.PlacaVeiculo, f.Nome AS Funcionario
FROM Ocorrencia o
JOIN Estadia e ON e.IdEstadia = o.IdEstadia
JOIN Funcionario f ON f.IdFuncionario = o.IdFuncionario
ORDER BY o.Data, o.Hora;
-- Resultado (30 linhas):
-- Data | Hora | Tipo | PlacaVeiculo | Funcionario
-- 2024-03-05 | 09:00:47 | Alarme disparado | KTP6E66 | Juliana Castro
-- 2024-03-05 | 10:02:27 | Objeto esquecido | KTP6E66 | Roberto Almeida
-- 2025-06-10 | 12:15:25 | Alarme disparado | RAC0R74 | Marcelo Ferreira
-- 2026-09-09 | 12:45:24 | Perda de ticket | KCP2E75 | Juliana Castro
-- 2026-10-01 | 11:59:58 | Pagamento recusado | RDR8J57 | Marcelo Ferreira
-- 2026-10-09 | 13:45:40 | Arranhão | SPU0K40 | Sandra Oliveira
-- 2026-10-09 | 14:31:11 | Objeto esquecido | SPU0K40 | Marcelo Ferreira
-- 2026-10-15 | 09:22:17 | Alarme disparado | FPS1X34 | Sandra Oliveira
-- 2026-10-15 | 13:53:48 | Pagamento recusado | FPS1X34 | Marcelo Ferreira
-- 2026-10-20 | 11:36:39 | Veículo mal estacionado | SMD3P18 | Marcelo Ferreira
-- 2026-10-22 | 16:27:44 | Arranhão | SPU0K40 | Sandra Oliveira
-- 2026-10-23 | 14:42:25 | Veículo mal estacionado | GNA1N09 | Roberto Almeida
-- 2026-10-23 | 17:36:24 | Perda de ticket | GNA1N09 | Sandra Oliveira
-- 2026-10-27 | 16:50:42 | Pagamento recusado | RAC0R74 | Sandra Oliveira
-- 2026-10-27 | 17:46:59 | Objeto esquecido | RAC0R74 | Roberto Almeida
-- 2026-10-30 | 12:31:45 | Veículo mal estacionado | GJZ7R65 | Sandra Oliveira
-- 2026-10-31 | 15:55:26 | Arranhão | XWR8S46 | Marcelo Ferreira
-- 2026-11-03 | 14:03:08 | Pagamento recusado | VVS2U28 | Sandra Oliveira
-- 2026-11-04 | 11:21:39 | Alarme disparado | UCW3H15 | Marcelo Ferreira
-- 2026-11-04 | 11:32:15 | Pagamento recusado | UCW3H15 | Marcelo Ferreira
-- 2026-11-04 | 12:53:29 | Veículo mal estacionado | RDR8J57 | Sandra Oliveira
-- 2026-11-04 | 18:31:34 | Veículo mal estacionado | GKJ0B19 | Marcelo Ferreira
-- 2026-11-07 | 08:41:19 | Pagamento recusado | XTZ7N55 | Marcelo Ferreira
-- 2026-11-07 | 09:02:56 | Arranhão | XTZ7N55 | Juliana Castro
-- 2026-11-10 | 14:09:56 | Perda de ticket | KTP6E66 | Juliana Castro
-- 2026-11-16 | 08:28:51 | Alarme disparado | WBU4Y96 | Juliana Castro
-- 2026-11-16 | 08:32:44 | Perda de ticket | WBU4Y96 | Marcelo Ferreira
-- 2026-11-23 | 10:35:59 | Objeto esquecido | RAC0R74 | Juliana Castro
-- 2026-11-23 | 13:21:15 | Alarme disparado | VVS2U28 | Roberto Almeida
-- 2026-11-23 | 15:21:12 | Objeto esquecido | SVE9Z64 | Marcelo Ferreira

-- Consulta 13: Quantas vagas estão livres agora?
SELECT es.Capacidade - (SELECT COUNT(*) FROM Estadia WHERE DataSaida IS NULL) AS VagasLivres
FROM Estacionamento es;
-- Resultado (1 linha):
-- VagasLivres
-- 76

-- Consulta 14: Valor devido em cada estadia rotativa encerrada (tarifa vigente na entrada; fração conta como hora cheia).
SELECT e.IdEstadia, e.PlacaVeiculo,
       (secs + 3599) / 3600 AS HorasCobradas,
       ((secs + 3599) / 3600) * t.ValorHora AS ValorDevido
FROM (SELECT *, strftime('%s', DataSaida || ' ' || HoraSaida)
               - strftime('%s', DataEntrada || ' ' || HoraEntrada) AS secs
      FROM Estadia WHERE DataSaida IS NOT NULL) e
JOIN Tarifa t ON e.DataEntrada BETWEEN t.DataInicio AND COALESCE(t.DataFim, '9999-12-31')
WHERE NOT EXISTS (SELECT 1 FROM Contrato c
                  WHERE c.PlacaVeiculo = e.PlacaVeiculo
                    AND e.DataEntrada BETWEEN c.DataInicio AND COALESCE(c.DataFim, '9999-12-31'))
ORDER BY e.IdEstadia;
-- Resultado (23 linhas):
-- idEstadia | PlacaVeiculo | HorasCobradas | ValorDevido
-- 1 | KTP6E66 | 7 | 56
-- 2 | RAC0R74 | 3 | 30
-- 5 | RDR8J57 | 1 | 12
-- 7 | GNA1N09 | 5 | 60
-- 8 | SPU0K40 | 6 | 72
-- 9 | FPS1X34 | 5 | 60
-- 10 | SMD3P18 | 5 | 60
-- 11 | SPU0K40 | 1 | 12
-- 12 | SVE9Z64 | 3 | 36
-- 13 | GNA1N09 | 6 | 72
-- 14 | RAC0R74 | 8 | 96
-- 15 | GJZ7R65 | 8 | 96
-- 18 | VVS2U28 | 3 | 36
-- 19 | RDR8J57 | 4 | 48
-- 20 | VVS2U28 | 2 | 24
-- 21 | UCW3H15 | 1 | 12
-- 22 | GKJ0B19 | 4 | 48
-- 23 | XTZ7N55 | 1 | 12
-- 24 | GKJ0B19 | 6 | 72
-- 25 | KTP6E66 | 4 | 48
-- 26 | UCW3H15 | 1 | 12
-- 27 | SVE9Z64 | 4 | 48
-- 29 | WBU4Y96 | 1 | 12

-- Consulta 15: Classificar cada estadia como rotativa ou de mensalista (contrato vigente na data da entrada).
SELECT e.IdEstadia, e.PlacaVeiculo, e.DataEntrada,
       CASE WHEN EXISTS (SELECT 1 FROM Contrato c
                         WHERE c.PlacaVeiculo = e.PlacaVeiculo
                           AND e.DataEntrada BETWEEN c.DataInicio AND COALESCE(c.DataFim, '9999-12-31'))
            THEN 'Mensalista' ELSE 'Rotativa' END AS Tipo
FROM Estadia e
ORDER BY e.IdEstadia;
-- Resultado (33 linhas):
-- idEstadia | PlacaVeiculo | DataEntrada | Tipo
-- 1 | KTP6E66 | 2024-03-05 | Rotativa
-- 2 | RAC0R74 | 2025-06-10 | Rotativa
-- 3 | KCP2E75 | 2026-08-27 | Mensalista
-- 4 | KCP2E75 | 2026-09-09 | Mensalista
-- 5 | RDR8J57 | 2026-10-01 | Rotativa
-- 6 | XWR8S46 | 2026-10-04 | Mensalista
-- 7 | GNA1N09 | 2026-10-08 | Rotativa
-- 8 | SPU0K40 | 2026-10-09 | Rotativa
-- 9 | FPS1X34 | 2026-10-15 | Rotativa
-- 10 | SMD3P18 | 2026-10-20 | Rotativa
-- 11 | SPU0K40 | 2026-10-22 | Rotativa
-- 12 | SVE9Z64 | 2026-10-23 | Rotativa
-- 13 | GNA1N09 | 2026-10-23 | Rotativa
-- 14 | RAC0R74 | 2026-10-27 | Rotativa
-- 15 | GJZ7R65 | 2026-10-30 | Rotativa
-- 16 | XWR8S46 | 2026-10-31 | Mensalista
-- 17 | KCP2E75 | 2026-11-03 | Mensalista
-- 18 | VVS2U28 | 2026-11-03 | Rotativa
-- 19 | RDR8J57 | 2026-11-04 | Rotativa
-- 20 | VVS2U28 | 2026-11-04 | Rotativa
-- 21 | UCW3H15 | 2026-11-04 | Rotativa
-- 22 | GKJ0B19 | 2026-11-04 | Rotativa
-- 23 | XTZ7N55 | 2026-11-07 | Rotativa
-- 24 | GKJ0B19 | 2026-11-08 | Rotativa
-- 25 | KTP6E66 | 2026-11-10 | Rotativa
-- 26 | UCW3H15 | 2026-11-13 | Rotativa
-- 27 | SVE9Z64 | 2026-11-15 | Rotativa
-- 28 | XME0L85 | 2026-11-16 | Mensalista
-- 29 | WBU4Y96 | 2026-11-16 | Rotativa
-- 30 | RAC0R74 | 2026-11-23 | Rotativa
-- 31 | XME0L85 | 2026-11-23 | Mensalista
-- 32 | VVS2U28 | 2026-11-23 | Rotativa
-- 33 | SVE9Z64 | 2026-11-23 | Rotativa

-- Consulta 16: Auditoria: quais placas têm mais de uma estadia em aberto? (deve retornar vazio)
SELECT PlacaVeiculo, COUNT(*) AS EmAberto
FROM Estadia
WHERE DataSaida IS NULL
GROUP BY PlacaVeiculo
HAVING COUNT(*) > 1;
-- Resultado (0 linhas):
-- PlacaVeiculo | EmAberto
-- (vazio)

-- Consulta 17: Auditoria: quais contratos do mesmo veículo têm períodos sobrepostos? (deve retornar vazio)
SELECT a.PlacaVeiculo, a.IdContrato AS ContratoA, b.IdContrato AS ContratoB
FROM Contrato a
JOIN Contrato b ON b.PlacaVeiculo = a.PlacaVeiculo AND a.IdContrato < b.IdContrato
WHERE a.DataInicio <= COALESCE(b.DataFim, '9999-12-31')
  AND b.DataInicio <= COALESCE(a.DataFim, '9999-12-31');
-- Resultado (0 linhas):
-- PlacaVeiculo | ContratoA | ContratoB
-- (vazio)
