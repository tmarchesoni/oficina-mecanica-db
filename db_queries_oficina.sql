-- PERGUNTA 1:
-- Quais veículos estão cadastrados e quem são seus proprietários?
-- (JOIN entre Cliente e Veiculo)
-- ----------------------------------------------------------------
SELECT
    c.Nome          AS Cliente,
    c.Telefone,
    v.Placa,
    v.Marca,
    v.Modelo,
    v.Ano
FROM Cliente c
INNER JOIN Veiculo v ON v.Cliente_CPF = c.CPF
ORDER BY c.Nome, v.Ano;

-- PERGUNTA 2:
-- Qual o histórico completo de ordens de serviço, com cliente,
-- veículo, equipe responsável e valores?
-- (JOIN múltiplo: 4 tabelas)
-- ----------------------------------------------------------------
SELECT
    os.idOrdemDeServico         AS OS,
    os.DataEmissao,
    os.DataPrevisaoConclusao,
    os.Status,
    c.Nome                      AS Cliente,
    v.Placa,
    v.Modelo,
    e.Nome                      AS Equipe,
    os.ValorTotal
FROM OrdemDeServico os
INNER JOIN Veiculo v ON v.Placa       = os.Veiculo_Placa
INNER JOIN Cliente c ON c.CPF         = os.Cliente_CPF
INNER JOIN Equipe  e ON e.idEquipe    = os.Equipe_idEquipe
ORDER BY os.DataEmissao;

-- PERGUNTA 3:
-- Quais ordens de serviço estão abertas ou em andamento?
-- (WHERE com IN + JOIN)
-- ----------------------------------------------------------------
SELECT
    os.idOrdemDeServico     AS OS,
    os.DataEmissao,
    os.DataPrevisaoConclusao,
    os.Status,
    c.Nome                  AS Cliente,
    c.Telefone,
    v.Modelo,
    e.Nome                  AS Equipe
FROM OrdemDeServico os
INNER JOIN Cliente c ON c.CPF       = os.Cliente_CPF
INNER JOIN Veiculo v ON v.Placa     = os.Veiculo_Placa
INNER JOIN Equipe  e ON e.idEquipe  = os.Equipe_idEquipe
WHERE os.Status IN ('Aberta', 'Em andamento')
ORDER BY os.DataEmissao;

-- PERGUNTA 4:
-- Qual o faturamento total e número de OS concluídas por equipe?
-- (GROUP BY + SUM + COUNT + HAVING + ORDER BY)
-- ----------------------------------------------------------------
SELECT
    e.Nome                      AS Equipe,
    COUNT(os.idOrdemDeServico)  AS Total_OS_Concluidas,
    SUM(os.ValorTotal)          AS Faturamento_Total
FROM Equipe e
INNER JOIN OrdemDeServico os ON os.Equipe_idEquipe = e.idEquipe
WHERE os.Status = 'Concluída'
GROUP BY e.idEquipe, e.Nome
HAVING SUM(os.ValorTotal) > 0
ORDER BY Faturamento_Total DESC;

-- PERGUNTA 5:
-- Quais mecânicos fazem parte de cada equipe?
-- (JOIN entre Mecanico e Equipe)
-- ----------------------------------------------------------------
SELECT
    e.Nome          AS Equipe,
    m.Nome          AS Mecanico,
    m.Especialidade,
    m.Endereco
FROM Equipe e
INNER JOIN Mecanico m ON m.Equipe_idEquipe = e.idEquipe
ORDER BY e.Nome, m.Nome;

-- PERGUNTA 6:
-- Quais serviços foram realizados em cada OS concluída,
-- com valor unitário base e valor cobrado?
-- (JOIN triplo: ServicoExecutado + Servico + OrdemDeServico)
-- ----------------------------------------------------------------
SELECT
    os.idOrdemDeServico     AS OS,
    os.DataEmissao,
    c.Nome                  AS Cliente,
    s.Descricao             AS Servico,
    s.ValorBase,
    se.Quantidade,
    se.Valor_total_servico
FROM ServicoExecutado se
INNER JOIN Servico        s  ON s.idServico            = se.Servico_idServico
INNER JOIN OrdemDeServico os ON os.idOrdemDeServico    = se.OrdemDeServico_idOrdemDeServico
INNER JOIN Cliente        c  ON c.CPF                  = os.Cliente_CPF
WHERE os.Status = 'Concluída'
ORDER BY os.idOrdemDeServico, s.Descricao;

-- PERGUNTA 7:
-- Quais peças foram utilizadas nas OS e qual o custo total
-- com peças por ordem de serviço?
-- (JOIN + GROUP BY + SUM) 
 SELECT
    os.idOrdemDeServico     AS OS,
    c.Nome                  AS Cliente,
    v.Modelo,
    SUM(pu.Valor_total_da_peca) AS Total_Pecas
FROM PecaUtilizada pu
INNER JOIN OrdemDeServico os ON os.idOrdemDeServico = pu.OrdemDeServico_idOrdemDeServico
INNER JOIN Cliente        c  ON c.CPF               = os.Cliente_CPF
INNER JOIN Veiculo        v  ON v.Placa             = os.Veiculo_Placa
GROUP BY os.idOrdemDeServico, c.Nome, v.Modelo
ORDER BY Total_Pecas DESC;

-- PERGUNTA 8:
-- Qual o detalhamento completo da OS 3 (serviços + peças + total)?
-- (UNION ALL para consolidar itens de naturezas diferentes)
-- ----------------------------------------------------------------
SELECT
    'Serviço'       AS Tipo,
    s.Descricao     AS Item,
    se.Quantidade,
    s.ValorBase     AS Preco_Unit,
    se.Valor_total_servico AS Subtotal
FROM ServicoExecutado se
INNER JOIN Servico s ON s.idServico = se.Servico_idServico
WHERE se.OrdemDeServico_idOrdemDeServico = 3
 
UNION ALL
 
SELECT
    'Peça',
    p.Nome,
    pu.Quantidade,
    p.ValorUnitario,
    pu.Valor_total_da_peca
FROM PecaUtilizada pu
INNER JOIN Peca p ON p.idPeca = pu.Peca_idPeca
WHERE pu.OrdemDeServico_idOrdemDeServico = 3
 
UNION ALL
 
SELECT
    'TOTAL', '—', NULL, NULL,
    (
        SELECT COALESCE(SUM(se2.Valor_total_servico), 0)
        FROM ServicoExecutado se2
        WHERE se2.OrdemDeServico_idOrdemDeServico = 3
    ) + (
        SELECT COALESCE(SUM(pu2.Valor_total_da_peca), 0)
        FROM PecaUtilizada pu2
        WHERE pu2.OrdemDeServico_idOrdemDeServico = 3
    );
 
 -- PERGUNTA 9:
-- Quais clientes têm mais de um veículo cadastrado na oficina?
-- (GROUP BY + HAVING COUNT > 1)
-- ----------------------------------------------------------------
SELECT
    c.Nome                  AS Cliente,
    c.Telefone,
    COUNT(v.Placa)          AS Qtd_Veiculos
FROM Cliente c
INNER JOIN Veiculo v ON v.Cliente_CPF = c.CPF
GROUP BY c.CPF, c.Nome, c.Telefone
HAVING COUNT(v.Placa) > 1
ORDER BY Qtd_Veiculos DESC;
 
 -- PERGUNTA 10:
-- Quais clientes nunca abriram uma ordem de serviço?
-- (LEFT JOIN + IS NULL — anti-join)
-- ----------------------------------------------------------------
SELECT
    c.Nome,
    c.Telefone,
    c.CPF
FROM Cliente c
LEFT JOIN OrdemDeServico os ON os.Cliente_CPF = c.CPF
WHERE os.idOrdemDeServico IS NULL;