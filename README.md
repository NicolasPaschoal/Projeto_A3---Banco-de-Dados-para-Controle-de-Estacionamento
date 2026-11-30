# Projeto A3 - Banco de Dados para Controle de Estacionamento

## Alunos

| Nome | RA |
|------|----|
| Nícolas Raphael Paschoal | 825125318 |
| Felipe Neves de Carvalho | 82510459 |
| Vitor Felix Costa | 825121829 |
| Gabriel Rosa Bravo | 82515327 |

## Sobre o projeto

Este projeto tem como objetivo desenvolver um banco de dados, contemplando as etapas de modelagem conceitual, lógica e física. Ao final, o trabalho será apresentado como nosso **Projeto A3**, para a conclusão do semestre na **Universidade São Judas Tadeu – Campus Butantã**.

## O que ele faz?

O banco de dados implementado em SQLite, gerencia toda a operação de um estacionamento que atende tanto veículos rotativos (avulsos) quanto mensalistas, integrando a base fixa de marcas e modelos fornecida com 11 tabelas próprias

Na prática, o sistema acompanha o ciclo completo do veículo no pátio: registra a entrada, mantém o controle de ocupação em relação à capacidade de 80 vagas, identifica automaticamente se a estadia é coberta por um contrato mensal vigente naquela data e, caso seja rotativa, permite apurar o valor devido conforme a tarifa histórica vigente na data de entrada, arredondando frações de hora para cima. Além disso, o banco controla contratos e mensalidades por competência (pagas e pendentes), pagamentos nas quatro modalidades aceitas (Dinheiro, Débito, Crédito e PIX) e o histórico de ocorrências vinculadas a cada estadia.

## Estrutura do projeto

- `docs/`: Documentação e diagramas do projeto.
- `sql/`: Scripts SQL utilizados na implementação.

## Etapas do desenvolvimento

1. Modelagem conceitual (DER).
2. Modelagem lógica.
3. Modelagem física.
4. Implementação do banco de dados.
5. Inserção de dados.
6. Desenvolvimento de consultas SQL.

## Como Reproduzir o Banco (DB Browser for SQLite)

1. Baixe ou clone este repositório.
2. Abra o **DB Browser for SQLite** e clique em `New Database` para criar um arquivo `.db` (por exemplo, `estacionamento.db`).
3. Acesse a aba **Executar SQL** (`Execute SQL`).
4. Abra e execute os scripts **exatamente nesta ordem**:
   1. `sql/00-base-fornecida.sql`
   2. `sql/01-schema.sql` *(já inicia com `PRAGMA foreign_keys = ON;`)*
   3. `sql/02-dados.sql`
   4. `sql/03-consultas.sql`

## Diagramas do Projeto

[📁 Visualizar o diagrama conceitual](https://github.com/NicolasPaschoal/Projeto_A3---Banco-de-Dados-para-Controle-de-Estacionamento/tree/main/docs/01-conceitual)

[📁 Visualizar o diagrama lógico](https://github.com/NicolasPaschoal/Projeto_A3---Banco-de-Dados-para-Controle-de-Estacionamento/tree/main/docs/02-logico)

[📁 Visualizar o diagrama lógico](https://github.com/NicolasPaschoal/Projeto_A3---Banco-de-Dados-para-Controle-de-Estacionamento/tree/main/docs/03-fisico)

## Tecnologias utilizadas

- SQL
- SQLite
- BrModelo (Versão Web)
- BrModelo (Versão App)
- DB Browser for SQLite




