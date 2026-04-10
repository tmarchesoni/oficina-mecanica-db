CREATE DATABASE IF NOT EXISTS officine_mechanic;
USE officine_mechanic;

SET default_storage_engine=InnoDB;

CREATE TABLE Cliente (
    CPF         CHAR(11)        PRIMARY KEY,
    Nome        VARCHAR(100)    NOT NULL,
    Telefone    VARCHAR(15),
    Endereco    VARCHAR(150)
);

CREATE TABLE Veiculo (
    Placa           CHAR(7)         PRIMARY KEY,
    Marca           VARCHAR(50)     NOT NULL,
    Modelo          VARCHAR(45)     NOT NULL,
    Ano             VARCHAR(45)     NOT NULL,
    Cliente_CPF     CHAR(11)        NOT NULL,
    CONSTRAINT fk_veiculo_cliente
        FOREIGN KEY (Cliente_CPF) REFERENCES Cliente(CPF)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE Equipe (
    idEquipe    INT             PRIMARY KEY AUTO_INCREMENT,
    Nome        VARCHAR(45)     NOT NULL
);

CREATE TABLE Mecanico (
    idMecanico      INT             PRIMARY KEY AUTO_INCREMENT,
    Nome            VARCHAR(100)    NOT NULL,
    Endereco        VARCHAR(150),
    Especialidade   VARCHAR(50),
    Equipe_idEquipe INT             NOT NULL,
    CONSTRAINT fk_mecanico_equipe
        FOREIGN KEY (Equipe_idEquipe) REFERENCES Equipe(idEquipe)
        ON DELETE RESTRICT
);

CREATE TABLE OrdemDeServico (
    idOrdemDeServico        INT             PRIMARY KEY AUTO_INCREMENT,
    DataEmissao             DATE            NOT NULL DEFAULT (CURRENT_DATE),
    ValorTotal              DECIMAL(10,2)   DEFAULT 0.00,
    Status                  VARCHAR(20)     NOT NULL
                                DEFAULT 'Aberta'
                                CHECK (Status IN ('Aberta','Em andamento','Concluída','Cancelada')),
    DataPrevisaoConclusao   DATE,
    Veiculo_Placa           CHAR(7)         NOT NULL,
    Cliente_CPF             CHAR(11)        NOT NULL,
    Equipe_idEquipe         INT             NOT NULL,
    CONSTRAINT fk_os_veiculo
        FOREIGN KEY (Veiculo_Placa) REFERENCES Veiculo(Placa)
        ON DELETE RESTRICT,
    CONSTRAINT fk_os_cliente
        FOREIGN KEY (Cliente_CPF) REFERENCES Cliente(CPF)
        ON DELETE RESTRICT,
    CONSTRAINT fk_os_equipe
        FOREIGN KEY (Equipe_idEquipe) REFERENCES Equipe(idEquipe)
        ON DELETE RESTRICT
);

CREATE TABLE Peca (
    idPeca          INT             PRIMARY KEY AUTO_INCREMENT,
    Nome            VARCHAR(100)    NOT NULL,
    ValorUnitario   DECIMAL(10,2)   NOT NULL
);


CREATE TABLE Servico (
    idServico   INT             PRIMARY KEY AUTO_INCREMENT,
    Descricao   VARCHAR(100)    NOT NULL,
    ValorBase   DECIMAL(10,2)   NOT NULL
);

CREATE TABLE ServicoExecutado (
    Servico_idServico                   INT             NOT NULL,
    OrdemDeServico_idOrdemDeServico     INT             NOT NULL,
    Quantidade                          INT             NOT NULL DEFAULT 1,
    Valor_total_servico                 DECIMAL(10,2)   NOT NULL,
    PRIMARY KEY (Servico_idServico, OrdemDeServico_idOrdemDeServico),
    CONSTRAINT fk_se_servico
        FOREIGN KEY (Servico_idServico) REFERENCES Servico(idServico)
        ON DELETE RESTRICT,
    CONSTRAINT fk_se_os
        FOREIGN KEY (OrdemDeServico_idOrdemDeServico) REFERENCES OrdemDeServico(idOrdemDeServico)
        ON DELETE CASCADE
);

CREATE TABLE PecaUtilizada (
    OrdemDeServico_idOrdemDeServico INT             NOT NULL,
    Peca_idPeca                     INT             NOT NULL,
    Quantidade                      INT             NOT NULL DEFAULT 1,
    Valor_total_da_peca             DECIMAL(10,2)   NOT NULL,
    PRIMARY KEY (OrdemDeServico_idOrdemDeServico, Peca_idPeca),
    CONSTRAINT fk_pu_os
        FOREIGN KEY (OrdemDeServico_idOrdemDeServico) REFERENCES OrdemDeServico(idOrdemDeServico)
        ON DELETE CASCADE,
    CONSTRAINT fk_pu_peca
        FOREIGN KEY (Peca_idPeca) REFERENCES Peca(idPeca)
        ON DELETE RESTRICT
);
