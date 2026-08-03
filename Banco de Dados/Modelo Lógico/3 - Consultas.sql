----1. Liste o nome dos animais, a espécie a que pertencem e a descrição da espécie.
SELECT a.nome AS Animal_nome, e.nome AS nome_especie, e.descricao
FROM animal AS a
JOIN especie AS e ON a.id_especie = e.id_especie

----2. Liste o nome dos animais, o tipo de espaço onde estão e o nome da ala correspondente.
SELECT an.nome AS animal_nome, e.tipo, a.nome AS nome_ala
FROM animal AS an
JOIN espaco AS e ON an.id_espaco = e.id_espaco
JOIN ala AS a ON e.id_ala = a.id_ala

----3. Apresente o total de animais cadastrados por espécie.
SELECT e.nome AS especie_nome, COUNT(*) AS Quantidade_cadastrado
FROM especie AS e
JOIN animal as a ON a.id_especie = e.id_especie
GROUP BY e.nome
ORDER BY Quantidade_cadastrado DESC;

----4. Liste os veterinários e a quantidade de consultas realizadas por cada um. Considerar apenas funcionários cujo cargo seja “Veterinário”.
SELECT f.nome AS nome_veterinarios, COUNT(*) AS quantidade_consultas
FROM consulta as c
JOIN funcionario AS f ON c.id_funcionario = f.id_funcionario
GROUP BY f.nome, id_cargo = 1;

----5. Liste os animais que nunca passaram por consulta veterinária.
SELECT an.nome AS nome_animal, COUNT(id_consulta)
FROM animal AS an
LEFT JOIN consulta AS c ON c.id_animal = an.id_animal
GROUP BY an.nome
HAVING COUNT (id_consulta) < 1;


----6. Apresente o nome das alas e a quantidade de espaços existentes em cada uma.
SELECT a.nome AS nome_da_ala, COUNT(e.id_espaco) as quantidade_espaços
FROM ala AS a
JOIN espaco AS e ON e.id_ala = a.id_ala
GROUP BY a.id_ala, a.nome
ORDER BY quantidade_espaços DESC;

----7. Liste os espaços que estão acima da capacidade máxima permitida, apresentando: código do espaço ; tipo do espaço; capacidade máxima ; quantidade atual de animais.
SELECT e.cod_interno AS Codigo_espaço, e.tipo AS Tipo_espaço, e.capacidade, COUNT(a.id_animal) AS quantidade_maxima
FROM espaco AS e
JOIN animal AS a ON e.id_espaco = a.id_espaco
GROUP BY e.id_espaco, e.cod_interno, e.capacidade, e.tipo
HAVING COUNT (a.id_animal) > e.capacidade;

----8. Apresente o nome do(s) veterinário(s) que realizou(aram) o maior número de consultas.
SELECT f.nome AS Veterinario, COUNT(c.id_consulta) AS quantidade_de_consulta
FROM funcionario AS f
JOIN consulta AS c ON f.id_funcionario = c.id_funcionario
GROUP BY f.id_funcionario, f.nome
ORDER BY quantidade_de_consulta DESC
LIMIT 1;

----9. Apresente a ala que possui o maior número de consultas realizadas em seus animais.
SELECT al.nome AS ALA_nome, COUNT(c.id_consulta) AS qtd_animal_consultado
FROM ala AS al
JOIN espaco AS es ON al.id_ala = es.id_ala
JOIN animal AS an ON an.id_espaco = es.id_espaco
JOIN consulta AS c ON an.id_animal = c.id_animal
GROUP BY al.nome, al.id_ala
ORDER BY qtd_animal_consultado DESC
LIMIT 1;


----10. Questão livre: construa uma consulta em SQL diferente das solicitadas nos itens anteriores escrevendo o enunciado e os comandos em SQL necessários para que ela seja executada com sucesso, envolvendo pelo menos 3 tabelas e utilizando JOIN.
--- Liste o nome dos animais, a espécie, o nome da ala onde estão e a quantidade de consultas que cada animal já realizou.

SELECT a.nome AS animal, e.nome AS especie, al.nome AS ala, COUNT(c.id_consulta) AS Total_consultas
FROM animal a
JOIN especie e ON a.id_especie = e.id_especie
JOIN espaco es ON a.id_espaco = es.id_espaco
JOIN ala al ON es.id_ala = al.id_ala
LEFT JOIN consulta c ON a.id_animal = c.id_animal
GROUP BY a.nome, e.nome, al.nome
ORDER BY Total_consultas DESC;