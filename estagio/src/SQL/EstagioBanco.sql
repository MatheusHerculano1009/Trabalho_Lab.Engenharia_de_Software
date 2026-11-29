-- ============================================================
-- Sistema de Estágio - Banco de dados MySQL
-- Cria o banco, as tabelas e insere dados de exemplo.
--
-- Como usar:
--   MySQL Workbench: abra este arquivo e execute (raio).
-- 
--
-- ATENÇÃO: este script APAGA as tabelas empresa, estagiario e contrato
-- (se existirem) e recria tudo do zero.
-- ============================================================

CREATE DATABASE IF NOT EXISTS estagio
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE estagio;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS contrato;
DROP TABLE IF EXISTS estagiario;
DROP TABLE IF EXISTS empresa;
SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- Empresa
-- ------------------------------------------------------------
CREATE TABLE empresa (
    id                BIGINT       NOT NULL AUTO_INCREMENT,
    nome_empresa      VARCHAR(255),
    cnpj              VARCHAR(255),
    area_atuacao      VARCHAR(255),
    cidade            VARCHAR(255),
    cep               VARCHAR(255),
    email             VARCHAR(255),
    site              VARCHAR(255),
    telefone          VARCHAR(255),
    nome_contato      VARCHAR(255),
    cargo_contato     VARCHAR(255),
    area_departamento VARCHAR(255),
    linkedin          VARCHAR(255),
    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Estagiário (RA é único e tem 13 dígitos)
-- ------------------------------------------------------------
CREATE TABLE estagiario (
    id                BIGINT       NOT NULL AUTO_INCREMENT,
    nome              VARCHAR(255),
    ra                VARCHAR(13),
    telefone          VARCHAR(255),
    email             VARCHAR(255),
    curso             VARCHAR(255),
    semestre          VARCHAR(255),
    periodo           INT,
    turno             VARCHAR(255),
    escola_origem     VARCHAR(255),
    endereco_escola   VARCHAR(255),
    vezes_vestibular  INT,
    faixa_renda       VARCHAR(255),
    etnia             VARCHAR(255),
    genero            VARCHAR(255),
    PRIMARY KEY (id),
    UNIQUE KEY uk_estagiario_ra (ra)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Contrato (liga um estagiário a uma empresa)
-- ------------------------------------------------------------
CREATE TABLE contrato (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    empresa_id       BIGINT       NOT NULL,
    estagiario_id    BIGINT       NOT NULL,
    inicio_contrato  DATE,
    termino_contrato DATE,
    carga_horaria    INT          NOT NULL,
    area             VARCHAR(255),
    cargo            VARCHAR(255),
    funcao           VARCHAR(255),
    modalidade       VARCHAR(255),
    supervisor       VARCHAR(255),
    cargo_supervisor VARCHAR(255),
    PRIMARY KEY (id),
    CONSTRAINT fk_contrato_empresa    FOREIGN KEY (empresa_id)    REFERENCES empresa (id),
    CONSTRAINT fk_contrato_estagiario FOREIGN KEY (estagiario_id) REFERENCES estagiario (id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Dados de exemplo
-- ------------------------------------------------------------
-- EMPRESAS
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('TechNova Sistemas','12345678000101','Tecnologia','São Paulo','01310100','contato@technova.com.br','www.technova.com.br','11987650','Carla Mendes','Gerente de TI','Desenvolvimento','linkedin.com/company/technova');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('Banco Horizonte','23456789000102','Financeiro','São Paulo','01046010','rh@bancohorizonte.com.br','www.bancohorizonte.com.br','11976540','Paulo Ribeiro','Coordenador de RH','Recursos Humanos','linkedin.com/company/bancohorizonte');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('Logística Rápida','34567890000103','Logística','Guarulhos','07011000','contato@lograpida.com.br','www.lograpida.com.br','11965430','Marcos Lima','Supervisor','Operações','linkedin.com/company/lograpida');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('Clínica Vida Plena','45678901000104','Saúde','São Paulo','03047000','adm@vidaplena.com.br','www.vidaplena.com.br','11954320','Renata Souza','Administradora','Administrativo','linkedin.com/company/vidaplena');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('Construtora Alicerce','56789012000105','Construção Civil','Osasco','06010000','rh@alicerce.com.br','www.alicerce.com.br','11943210','Fernando Costa','Engenheiro','Engenharia','linkedin.com/company/alicerce');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('EduMais Cursos','67890123000106','Educação','Santo André','09010100','contato@edumais.com.br','www.edumais.com.br','11932100','Juliana Alves','Coordenadora','Pedagógico','linkedin.com/company/edumais');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('DataSul Analytics','78901234000107','Tecnologia','São Paulo','04538133','oi@datasul.com.br','www.datasul.com.br','11921090','Rafael Torres','Líder de Dados','Dados','linkedin.com/company/datasul');
INSERT INTO empresa (nome_empresa,cnpj,area_atuacao,cidade,cep,email,site,telefone,nome_contato,cargo_contato,area_departamento,linkedin) VALUES ('Mercado Bom Preço','89012345000108','Varejo','São Paulo','08210000','rh@bompreco.com.br','www.bompreco.com.br','11910980','Sandra Nunes','Gerente','Comercial','linkedin.com/company/bompreco');
-- ESTAGIÁRIOS
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Ana Souza','1110482400001','11953464097','ana.souza@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','1º',1,'Manhã','E.E. Prof. Mário Covas','Rua das Acácias, 120 - São Paulo',1,NULL,NULL,'Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Bruno Lima','1110482400002','11919722233','bruno.lima@fatec.sp.gov.br','Gestão Empresarial','2º',2,'Tarde','E.E. Jardim Helena','Av. Jardim Helena, 800 - São Paulo',2,'Acima de 5 salários Mínimos','Branca','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Camila Rocha','1110482400003','11988220482','camila.rocha@fatec.sp.gov.br','Logística','3º',3,'Noite','Colégio Objetivo','Av. Paulista, 900 - São Paulo',1,'Até 1 salário Mínimo','Parda','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Daniel Alves','1110482400004','11921535642','daniel.alves@fatec.sp.gov.br','Ciência de Dados','4º',4,'Manhã','ETEC Itaquera','Rua Itaquera, 55 - São Paulo',2,'De 1 a 3 salários Mínimos','Branca','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Eduarda Martins','1110482400005','11942301241','eduarda.martins@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','5º',5,'Tarde','E.E. Cecília Meireles','Rua Cecília, 300 - Guarulhos',1,'Acima de 5 salários Mínimos','Branca','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Felipe Santos','1110482400006','11985893910','felipe.santos@fatec.sp.gov.br','Gestão Empresarial','6º',6,'Noite','Colégio Anglo','Rua da Consolação, 1500 - São Paulo',1,'Acima de 5 salários Mínimos','Branca','Outro');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Gabriela Costa','1110482400007','11987457446','gabriela.costa@fatec.sp.gov.br','Logística','1º',1,'Manhã','E.E. Prof. Mário Covas','Rua das Acácias, 120 - São Paulo',2,'De 1 a 3 salários Mínimos','Branca','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Henrique Dias','1110482400008','11939673100','henrique.dias@fatec.sp.gov.br','Ciência de Dados','2º',2,'Tarde','E.E. Jardim Helena','Av. Jardim Helena, 800 - São Paulo',1,'Acima de 5 salários Mínimos','Branca','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Isabela Ferreira','1110482400009','11966255890','isabela.ferreira@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','3º',3,'Noite','Colégio Objetivo','Av. Paulista, 900 - São Paulo',1,'De 1 a 3 salários Mínimos','Parda','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('João Pereira','1110482400010','11986626738','joao.pereira@fatec.sp.gov.br','Gestão Empresarial','4º',4,'Manhã','ETEC Itaquera','Rua Itaquera, 55 - São Paulo',1,'Até 1 salário Mínimo',NULL,'Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Karen Oliveira','1110482400011','11988061052','karen.oliveira@fatec.sp.gov.br','Logística','5º',5,'Tarde','E.E. Cecília Meireles','Rua Cecília, 300 - Guarulhos',2,'De 1 a 3 salários Mínimos','Branca','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Lucas Ribeiro','1110482400012','11959982352','lucas.ribeiro@fatec.sp.gov.br','Ciência de Dados','6º',6,'Noite','Colégio Anglo','Rua da Consolação, 1500 - São Paulo',1,NULL,'Preta','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Mariana Gomes','1110482400013','11993082061','mariana.gomes@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','1º',1,'Manhã','E.E. Prof. Mário Covas','Rua das Acácias, 120 - São Paulo',1,'Até 1 salário Mínimo','Branca','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Nicolas Araújo','1110482400014','11952164119','nicolas.araujo@fatec.sp.gov.br','Gestão Empresarial','2º',2,'Tarde','E.E. Jardim Helena','Av. Jardim Helena, 800 - São Paulo',2,'Acima de 5 salários Mínimos','Amarela','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Otávio Barros','1110482400015','11950234045','otavio.barros@fatec.sp.gov.br','Logística','3º',3,'Noite','Colégio Objetivo','Av. Paulista, 900 - São Paulo',1,'Acima de 5 salários Mínimos','Parda','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Patrícia Melo','1110482400016','11920986393','patricia.melo@fatec.sp.gov.br','Ciência de Dados','4º',4,'Manhã','ETEC Itaquera','Rua Itaquera, 55 - São Paulo',2,'De 1 a 3 salários Mínimos','Preta','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Rafael Cardoso','1110482400017','11956100526','rafael.cardoso@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','5º',5,'Tarde','E.E. Cecília Meireles','Rua Cecília, 300 - Guarulhos',3,'De 3 a 5 salários Mínimos','Amarela','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Sofia Teixeira','1110482400018','11991733095','sofia.teixeira@fatec.sp.gov.br','Gestão Empresarial','6º',6,'Noite','Colégio Anglo','Rua da Consolação, 1500 - São Paulo',1,'Acima de 5 salários Mínimos','Parda','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Thiago Moreira','1110482400019','11978710461','thiago.moreira@fatec.sp.gov.br','Logística','1º',1,'Manhã','E.E. Prof. Mário Covas','Rua das Acácias, 120 - São Paulo',2,'Até 1 salário Mínimo',NULL,'Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Vitória Nascimento','1110482400020','11930399018','vitoria.nascimento@fatec.sp.gov.br','Ciência de Dados','2º',2,'Tarde','E.E. Jardim Helena','Av. Jardim Helena, 800 - São Paulo',2,'De 1 a 3 salários Mínimos','Parda','Masculino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Wesley Pinto','1110482400021','11999686414','wesley.pinto@fatec.sp.gov.br','Análise e Desenvolvimento de Sistemas','3º',3,'Noite','Colégio Objetivo','Av. Paulista, 900 - São Paulo',1,'Acima de 5 salários Mínimos','Branca','Feminino');
INSERT INTO estagiario (nome,ra,telefone,email,curso,semestre,periodo,turno,escola_origem,endereco_escola,vezes_vestibular,faixa_renda,etnia,genero) VALUES ('Yasmin Carvalho','1110482400022','11957000147','yasmin.carvalho@fatec.sp.gov.br','Gestão Empresarial','4º',4,'Manhã','ETEC Itaquera','Rua Itaquera, 55 - São Paulo',2,'De 3 a 5 salários Mínimos','Parda','Masculino');
-- CONTRATOS (ligam estagiário ao CNPJ da empresa e ao RA do aluno)
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='12345678000101'),(SELECT id FROM estagiario WHERE ra='1110482400001'),'2025-02-03','2025-12-19',20,'Desenvolvimento','Estagiário de Desenvolvimento','Desenvolver telas e rotinas em Java','Presencial','Supervisor Carla','Gerente de TI');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='23456789000102'),(SELECT id FROM estagiario WHERE ra='1110482400002'),'2025-08-01','2026-07-31',25,'Dados','Estagiário de Dados','Montar relatórios e consultas SQL','Remoto','Supervisor Paulo','Coordenador de RH');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='34567890000103'),(SELECT id FROM estagiario WHERE ra='1110482400003'),'2026-02-02','2027-01-29',30,'Administrativo','Auxiliar Administrativo','Apoio a rotinas administrativas','Híbrido','Supervisor Marcos','Supervisor');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='45678901000104'),(SELECT id FROM estagiario WHERE ra='1110482400004'),'2026-05-04',NULL,30,'Logística','Estagiário de Logística','Controle de entregas e estoque','Presencial','Supervisor Renata','Administradora');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='56789012000105'),(SELECT id FROM estagiario WHERE ra='1110482400005'),'2026-08-10','2027-08-09',20,'Suporte','Estagiário de Suporte','Atendimento e suporte técnico','Remoto','Supervisor Fernando','Engenheiro');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='67890123000106'),(SELECT id FROM estagiario WHERE ra='1110482400006'),'2024-09-02','2025-08-29',25,'Recursos Humanos','Estagiário de RH','Apoio em recrutamento','Híbrido','Supervisor Juliana','Coordenadora');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='78901234000107'),(SELECT id FROM estagiario WHERE ra='1110482400007'),'2025-02-03','2025-12-19',30,'Desenvolvimento','Estagiário de Desenvolvimento','Desenvolver telas e rotinas em Java','Presencial','Supervisor Rafael','Líder de Dados');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='89012345000108'),(SELECT id FROM estagiario WHERE ra='1110482400008'),'2025-08-01','2026-07-31',30,'Dados','Estagiário de Dados','Montar relatórios e consultas SQL','Remoto','Supervisor Sandra','Gerente');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='12345678000101'),(SELECT id FROM estagiario WHERE ra='1110482400009'),'2026-02-02','2027-01-29',20,'Administrativo','Auxiliar Administrativo','Apoio a rotinas administrativas','Híbrido','Supervisor Carla','Gerente de TI');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='23456789000102'),(SELECT id FROM estagiario WHERE ra='1110482400010'),'2026-05-04',NULL,25,'Logística','Estagiário de Logística','Controle de entregas e estoque','Presencial','Supervisor Paulo','Coordenador de RH');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='34567890000103'),(SELECT id FROM estagiario WHERE ra='1110482400011'),'2026-08-10','2027-08-09',30,'Suporte','Estagiário de Suporte','Atendimento e suporte técnico','Remoto','Supervisor Marcos','Supervisor');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='45678901000104'),(SELECT id FROM estagiario WHERE ra='1110482400012'),'2024-09-02','2025-08-29',30,'Recursos Humanos','Estagiário de RH','Apoio em recrutamento','Híbrido','Supervisor Renata','Administradora');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='56789012000105'),(SELECT id FROM estagiario WHERE ra='1110482400013'),'2025-02-03','2025-12-19',20,'Desenvolvimento','Estagiário de Desenvolvimento','Desenvolver telas e rotinas em Java','Presencial','Supervisor Fernando','Engenheiro');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='67890123000106'),(SELECT id FROM estagiario WHERE ra='1110482400014'),'2025-08-01','2026-07-31',25,'Dados','Estagiário de Dados','Montar relatórios e consultas SQL','Remoto','Supervisor Juliana','Coordenadora');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='78901234000107'),(SELECT id FROM estagiario WHERE ra='1110482400015'),'2026-02-02','2027-01-29',30,'Administrativo','Auxiliar Administrativo','Apoio a rotinas administrativas','Híbrido','Supervisor Rafael','Líder de Dados');
INSERT INTO contrato (empresa_id,estagiario_id,inicio_contrato,termino_contrato,carga_horaria,area,cargo,funcao,modalidade,supervisor,cargo_supervisor) VALUES ((SELECT id FROM empresa WHERE cnpj='89012345000108'),(SELECT id FROM estagiario WHERE ra='1110482400016'),'2026-05-04',NULL,30,'Logística','Estagiário de Logística','Controle de entregas e estoque','Presencial','Supervisor Sandra','Gerente');