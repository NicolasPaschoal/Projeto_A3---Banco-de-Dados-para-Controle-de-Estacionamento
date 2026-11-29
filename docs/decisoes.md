# Decisões do grupo

Onde as regras não diziam como fazer, o nosso grupo decidiu seguir desta forma:

- **Tipo da estadia:** não guardamos. Ela é de mensalista se o veículo tem contrato vigente na data da entrada, e isso a consulta descobre.
- **Valor devido:** também não guardamos. Calculamos pela tarifa da data de entrada vezes as horas. O banco guarda só o valor pago.
- **Horas:** os minutos são arredondados para cima. Duas horas exatas cobram 2, e 2h30 cobram 3.
- **Saída da estadia:** fica vazia enquanto o carro está dentro. Quando preenchida, vem com data e hora, depois da entrada.
- **Vagas livres:** calculadas na hora, com a capacidade menos as estadias sem saída.
- **Tipos de ocorrência:** a regra não define, então o tipo é texto livre, com `Outros` como padrão.
- **Loja conveniada:** só o cadastro do nome. A estadia guarda a loja, sem desconto.
- **Tarifa e Estacionamento:** não têm relacionamento. O estacionamento é um só, e a tarifa de uma estadia é a que valia na data de entrada.
- **Vigência da tarifa:** `DataFim` vazia quer dizer que ela ainda vale. O banco não aceita duas tarifas com o mesmo início, mas não impede vigências sobrepostas.
- **Contrato:** `DataFim` pode ficar vazia, para contratos sem prazo. O mesmo cliente pode renovar o contrato do mesmo veículo em outro período.
- **Mensalidade:** é identificada pelo contrato mais a competência (`AAAA-MM`). Não repete o valor, porque ele já está no contrato.
- **Cliente no veículo e no contrato:** os dois guardam, porque são coisas diferentes: o cliente atual do veículo e o titular do contrato.
- **Cadastros:** cliente tem nome e `CPF_CNPJ` (que não se repete), e funcionário tem nome e CPF. A placa é texto de 7 caracteres.
- **Datas e horas:** guardadas como texto (`AAAA-MM-DD` e `HH:MM:SS`), porque o SQLite não tem tipo de data.
- **O que o banco não bloqueia:** duas estadias abertas da mesma placa e contratos sobrepostos. As consultas 16 e 17 verificam.
