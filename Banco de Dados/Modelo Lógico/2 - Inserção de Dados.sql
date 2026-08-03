INSERT INTO especie (nome, descricao) 
VALUES
('Leão', 'Felino carnívoro selvagem.'),
('Golfinho', 'Mamífero aquático.'),
('Arara', 'Ave colorida de florestas tropicais.'),
('Jacaré', 'Réptil semiaquático predador.'),
('Iguana', 'Réptil herbívoro de grande porte. Vivem em árvores');

INSERT INTO ala (nome) 
VALUES
('Ala Norte - Felinos'),
('Ala Leste - Aquática'),
('Ala Oeste - Tropical e Aves'),
('Ala Sul - Répteis'); 

INSERT INTO cargo (nome, salario_base) 
VALUES
('Veterinário', 6800.00),
('Cuidador', 2900.00),
('Zelador', 2100.00),
('Biólogo', 5200.00),
('Atendente', 2400.00);

INSERT INTO espaco (cod_interno, tipo, capacidade, id_ala)
VALUES
(101, 'Jaula', 3, 1),
(102, 'Tanque', 5, 2),      
(103, 'Lago', 8, 2),        
(104, 'Aviário', 20, 3),    
(105, 'Cativeiro', 4, 4),   
(106, 'Terrário', 2, 4);


INSERT INTO funcionario (nome, data_nascimento, cpf, rg, cep, estado, cidade, bairro, rua, id_cargo) 
VALUES
('Marcos', '1985-04-10', '111.222.333-44', '11.222.333-4', '85900-010', 'Paraná', 'Toledo', 'Centro', 'Rua Almirante Barroso, 410', 1), --- Veterinário
('Beatriz', '1992-08-22', '555.666.777-88', '55.666.777-8', '85902-100', 'Paraná', 'Toledo', 'Vila Industrial', 'Rua dos Pioneiros, 112', 1), --- Veterinário
('Ana Paula', '1990-03-15', '222.333.444-55', '22.333.444-5', '85905-200', 'Paraná', 'Toledo', 'Jardim Coopagro', 'Rua das Flores, 89', 2), --- Cuidador
('Pedro', '1988-11-05', '333.444.555-66', '33.444.555-6', '85933-000', 'Paraná', 'Ouro Verde do Oeste', 'Ouro Verde', 'Rua Porto Alegre, 2300', 3), --- Zelador
('Ricardo', '1983-07-29', '444.555.666-77', '44.555.666-7', '85903-150', 'Paraná', 'Toledo', 'Jardim Pancera', 'Rua São João, 745', 4), --- Biólogo
('Juliana', '1996-01-14', '666.777.888-99', '66.777.888-9', '85900-020', 'Paraná', 'Toledo', 'Centro', 'Rua Santos Dumont, 910', 5); --- Atendente


INSERT INTO animal (nome, cor, altura_m, id_especie, id_espaco)
VALUES
('Léo', 'Dourado', 1.20, 1, 1), --- Leão
('Lia', 'Dourado', 1.10, 1, 1), --- Leão
('Goldofredo', 'Cinza', 2.55, 2, 2), --- Golfinho
('Ararilda', 'Azul', 1.00, 3, 4), --- Arara
('Jacaré Dentudo', 'Verde', 2.21, 4, 5), --- Jacaré
('Jacaré Banguela', 'Preto', 1.90, 4, 5), --- Jacaré
('Lagatixa', 'Verde', 1.50, 5, 6); --- Iguana

INSERT INTO consulta (data_hora, diagnostico, observacoes, id_funcionario, id_animal, data_retorno) 
VALUES
('2026-06-10 09:00:00', 'Check-up de rotina', 'O leão apresenta excelente peso corporal e dentes limpos.', 1, 1, null),
('2026-06-12 14:30:00', 'Pele ressecada', 'Aplicada pomada hidratante própria pra golfinhos na nadadeira.', 2, 3, '2026-06-20'),
('2026-06-15 10:15:00', 'Desgaste natural no bico', 'Procedimento de lixamento estético.', 1, 4, null);


