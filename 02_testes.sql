BEGIN;
SET LOCAL plpgsql.check_asserts = on;

DO $$
DECLARE
    horario TIMESTAMP := LOCALTIMESTAMP + INTERVAL '7 days';
    nova INTEGER;
BEGIN
    CALL cadastrar_sessao(1, 1, 1, horario, 200);
    SELECT id INTO STRICT nova FROM sessoes
    WHERE paciente_id = 1 AND terapeuta_id = 1 AND sala_id = 1
      AND data_hora = horario AND valor = 200 AND status = 'agendada';

    CALL aplicar_desconto_sessao(nova, 10);
    ASSERT (SELECT valor = 180 FROM sessoes WHERE id = nova);
    CALL trocar_convenio(1, 2);
    ASSERT (SELECT convenio_id = 2 FROM pacientes WHERE id = 1);
    CALL trocar_convenio(1, 1);

    BEGIN
        CALL aplicar_desconto_sessao(1, 10);
        ASSERT false, 'Desconto em sessão realizada';
    EXCEPTION WHEN raise_exception THEN
        ASSERT SQLERRM LIKE 'Só é possível%';
    END;

    BEGIN
        CALL cadastrar_sessao(1, 1, 1, LOCALTIMESTAMP - INTERVAL '1 day', 200);
        ASSERT false, 'Data passada aceita';
    EXCEPTION WHEN raise_exception THEN
        ASSERT SQLERRM LIKE 'Informe uma data%';
    END;

    BEGIN
        CALL trocar_convenio(1, 1);
        ASSERT false, 'Troca repetida aceita';
    EXCEPTION WHEN raise_exception THEN
        ASSERT SQLERRM LIKE 'O paciente já%';
    END;
    RAISE NOTICE 'OK - cadastro, desconto, troca de convênio e validações.';
END;
$$;
ROLLBACK;
