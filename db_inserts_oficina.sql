-- Clientes
INSERT INTO Cliente (CPF, Nome, Telefone, Endereco) VALUES
('12345678901', 'Carlos Souza',     '48991110001', 'Rua das Flores, 10, Florianópolis'),
('98765432100', 'Mariana Lima',     '48992220002', 'Av. Beira Mar, 200, Florianópolis'),
('11122233344', 'João Pereira',     '48993330003', 'Rua XV de Novembro, 50, São José'),
('55566677788', 'Fernanda Costa',   '48994440004', 'Rod. SC-401, 300, Florianópolis'),
('33344455566', 'Ricardo Alves',    '48995550005', 'Rua Bocaiúva, 99, Florianópolis'),
('77788899900', 'Patrícia Nunes',   '48996660006', 'Rua Anita Garibaldi, 15, Palhoça'),
('10011011011', 'Bruno Mendes',     '48997770007', 'Rua Felipe Schmidt, 22, Florianópolis'),
('20022022022', 'Luciana Ferreira', '48998880008', 'Rua Trajano, 80, Florianópolis');

-- Veículos (Carlos tem 2 carros)
INSERT INTO Veiculo (Placa, Marca, Modelo, Ano, Cliente_CPF) VALUES
('ABC1D23', 'Volkswagen', 'Gol',     '2018', '12345678901'),
('XYZ9E87', 'Fiat',       'Palio',   '2015', '98765432100'),
('MNO3F45', 'Honda',      'Civic',   '2020', '11122233344'),
('GHI6G12', 'Toyota',     'Corolla', '2019', '55566677788'),
('JKL2H89', 'Chevrolet',  'Onix',    '2021', '33344455566'),
('PQR5I34', 'Ford',       'Ka',      '2017', '77788899900'),
('STU7J56', 'Hyundai',    'HB20',    '2022', '10011011011'),
('VWX0K78', 'Volkswagen', 'Polo',    '2020', '20022022022'),
('AAA1111', 'Fiat',       'Strada',  '2016', '12345678901');

-- Equipes
INSERT INTO Equipe (Nome) VALUES
('Equipe Motor'),
('Equipe Elétrica'),
('Equipe Suspensão'),
('Equipe Climatização');

-- Mecânicos (distribuídos entre equipes)
INSERT INTO Mecanico (Nome, Endereco, Especialidade, Equipe_idEquipe) VALUES
('Alexandre Ramos',  'Rua A, 10, Florianópolis', 'Motor e Câmbio',     1),
('Beatriz Santos',   'Rua B, 20, São José',       'Elétrica Veicular',  2),
('Cláudio Martins',  'Rua C, 30, Palhoça',        'Suspensão e Freios', 3),
('Daniela Rocha',    'Rua D, 40, Florianópolis',  'Ar-condicionado',    4),
('Eduardo Lima',     'Rua E, 50, São José',        'Motor e Câmbio',     1),
('Fábio Andrade',    'Rua F, 60, Florianópolis',  'Freios ABS',         3);

-- Serviços do catálogo
INSERT INTO Servico (Descricao, ValorBase) VALUES
('Troca de óleo e filtro',            80.00),
('Alinhamento e balanceamento',       120.00),
('Revisão dos freios',                200.00),
('Diagnóstico elétrico',              150.00),
('Troca de correia dentada',          350.00),
('Higienização do ar-condicionado',    90.00),
('Troca de amortecedor (par)',         300.00),
('Limpeza de bicos injetores',        180.00);

-- Peças
INSERT INTO Peca (Nome, ValorUnitario) VALUES
('Filtro de óleo',             35.00),
('Óleo motor 5W30 (1L)',       28.00),
('Pastilha de freio dianteira',95.00),
('Correia dentada',           160.00),
('Tensor da correia',          85.00),
('Fluido de freio DOT4',       22.00),
('Amortecedor dianteiro',     280.00),
('Filtro de ar',               40.00),
('Vela de ignição',            25.00),
('Fluido AC R134a',            55.00);

-- Ordens de Serviço
INSERT INTO OrdemDeServico
    (DataEmissao, ValorTotal, Status, DataPrevisaoConclusao, Veiculo_Placa, Cliente_CPF, Equipe_idEquipe)
VALUES
('2026-01-05', 196.00,  'Concluída',    '2026-01-05', 'ABC1D23', '12345678901', 1),
('2026-01-12', 670.00,  'Concluída',    '2026-01-15', 'XYZ9E87', '98765432100', 3),
('2026-01-20', 755.00,  'Concluída',    '2026-01-23', 'MNO3F45', '11122233344', 1),
('2026-02-03', 270.00,  'Concluída',    '2026-02-04', 'GHI6G12', '55566677788', 2),
('2026-02-10', 0.00,    'Em andamento', '2026-04-10', 'JKL2H89', '33344455566', 3),
('2026-02-18', 313.00,  'Concluída',    '2026-02-18', 'PQR5I34', '77788899900', 4),
('2026-03-01', 196.00,  'Concluída',    '2026-03-01', 'STU7J56', '10011011011', 1),
('2026-03-10', 0.00,    'Aberta',       '2026-04-10', 'VWX0K78', '20022022022', 2),
('2026-03-15', 780.00,  'Concluída',    '2026-03-17', 'AAA1111', '12345678901', 3),
('2026-03-20', 0.00,    'Cancelada',    '2026-03-21', 'ABC1D23', '12345678901', 4);

-- Serviços executados por OS
INSERT INTO ServicoExecutado
    (Servico_idServico, OrdemDeServico_idOrdemDeServico, Quantidade, Valor_total_servico)
VALUES
(1, 1,  1,  80.00),   -- OS1: troca de óleo
(3, 2,  1, 200.00),   -- OS2: revisão freios
(5, 3,  1, 350.00),   -- OS3: correia dentada
(4, 4,  1, 150.00),   -- OS4: diagnóstico elétrico
(2, 4,  1, 120.00),   -- OS4: alinhamento
(6, 6,  1,  90.00),   -- OS6: higienização AC
(1, 6,  1,  80.00),   -- OS6: troca de óleo
(1, 7,  1,  80.00),   -- OS7: troca de óleo
(7, 9,  1, 300.00),   -- OS9: amortecedor
(2, 9,  1, 120.00);   -- OS9: alinhamento

-- Peças utilizadas por OS
INSERT INTO PecaUtilizada
    (OrdemDeServico_idOrdemDeServico, Peca_idPeca, Quantidade, Valor_total_da_peca)
VALUES
(1,  1, 1,  35.00),   -- OS1: filtro de óleo
(1,  2, 4, 112.00),   -- OS1: 4L de óleo
(2,  3, 2, 190.00),   -- OS2: par de pastilhas
(2,  6, 1,  22.00),   -- OS2: fluido de freio
(3,  4, 1, 160.00),   -- OS3: correia dentada
(3,  5, 1,  85.00),   -- OS3: tensor
(6, 10, 1,  55.00),   -- OS6: fluido AC
(6,  8, 1,  40.00),   -- OS6: filtro de ar
(6,  1, 1,  35.00),   -- OS6: filtro de óleo
(6,  2, 4, 112.00),   -- OS6: 4L de óleo
(7,  1, 1,  35.00),   -- OS7: filtro de óleo
(7,  2, 4, 112.00),   -- OS7: 4L de óleo
(9,  7, 2, 560.00),   -- OS9: 2 amortecedores
(9,  3, 2, 190.00);   -- OS9: par de pastilhas