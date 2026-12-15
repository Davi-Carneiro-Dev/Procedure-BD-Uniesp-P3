# Banco de Dados II — Procedures

UNIESP · P3 · 2026.2 · PostgreSQL

[Solução dos três exercícios](01_procedures.sql)

As três procedures aplicam desconto em sessões agendadas, cadastram sessões e alteram o convênio de um paciente. Os testes conferem o valor após o desconto, o cadastro, a troca e a rejeição de chamadas inválidas.

## Como executar no pgAdmin

1. Em um banco vazio, execute a [base de exemplo](00_base_exemplo.sql). Pule esta etapa se já carregou a base da aula com os dados iniciais.
2. Execute o arquivo [01_procedures.sql](01_procedures.sql) inteiro.
3. Execute os [testes](02_testes.sql) e confira as mensagens de sucesso.

Os testes usam os IDs iniciais da base e terminam com ROLLBACK para desfazer as mudanças nos registros. As sequências de IDs podem avançar.
