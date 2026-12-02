USE mootech;

-- Sensores e seus tanques
SELECT
	s.id_sensor AS "ID do Sensor",
	CASE
		WHEN s.status_sensor = 1 THEN "Ativo"
        ELSE "Inativo"
	END AS "Status do Sensor",
	t.id_tanque AS Tanques,
	CONCAT(g.id_galpao,", Ala ", g.ala) AS Localização_Tanque
    
FROM sensor_temperatura_umidade s
JOIN tanque t
	ON s.fk_tanque = t.id_tanque
JOIN galpao g
	ON g.id_galpao = t.fk_galpao;


-- Temperatura alarmante
SELECT 
    l.id_leitura AS Leitura,
    l.temperatura,
    l.historico_registro,

    s.id_sensor AS Sensores,
    t.id_tanque AS Tanques,
    g.nome_galpao AS Galpao,

    CASE 
        WHEN l.temperatura > 4 THEN 'ALERTA'
        ELSE 'NORMAL'
    END AS status_temperatura

FROM leitura_sensor_temperatura_umidade l
JOIN sensor_temperatura_umidade s 
    ON l.fk_sensor_temperatura_umidade = s.id_sensor
JOIN tanque t 
    ON s.fk_tanque = t.id_tanque
JOIN galpao g 
    ON t.fk_galpao = g.id_galpao;


-- Sensores ativos
SELECT * FROM sensor_temperatura_umidade
WHERE status_sensor = 1;

-- Sensores em manutenção
SELECT * FROM sensor_temperatura_umidade
WHERE status_sensor = 2;