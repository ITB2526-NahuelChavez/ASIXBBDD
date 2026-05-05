-- Examen de SQL — 1r ASIX · Versió 2
-- RA4: Consultes, Funcions i JOINs
-- 
-- 
-- 
-- 
-- Mòdul
-- Bases de Dades
-- Curs
-- 2025–2026
-- Durada de la sessió
-- 3 hores
-- Data
-- 5-5-2026
-- Alumne/a
-- nahuel

-- Preguntes teòriques i conceptuals
-- Escriviu totes les respostes d'aquesta secció com a comentaris SQL dins el fitxer d'entrega, a continuació de l'enunciat de cada pregunta.

-- Pregunta 10 · [3 punts] 
-- Respon a les tres preguntes sobre el NATURAL JOIN:
-- 
-- a) En què consisteix el NATURAL JOIN? Quin resultat produeix i com determina les columnes de connexió entre les dues taules?
-- El natural Join consisteix en unir dues taules, determina en les columnes de connexió, comparant els noms i tipus de dades de les columnes en dues taules.

-- b) Per quin motiu no és recomanable usar-lo en bases de dades en entorns professionals o en equips de treball?
-- Perquè hi ha una possibilitat de que doni resultats d'error o resultats que no volguem si les taules tenen columnes amb el mateix nom, provoca errors difícils de detectar i mantenir, i més si les taules canvien amb en el futur. 

-- c) Quina alternativa hauries de fer servir i per quin motiu és preferible?
-- La alternativa seria utilitzar el JOIN amb ON, ens permetra especificar les columnes i evitar confusions o errors inesperats.



-- Pregunta 11 · [3 punts]
-- MySQL no implementa el FULL OUTER JOIN. Respon i desenvolupa:
-- a) Quin resultat produiria un FULL OUTER JOIN si existís a MySQL? En quina situació de negoci seria útil?
-- Doncs mostraria les files de les dues taules, combinant les files que tinguin coincidències en les columnes de connexió i mostrant NULL en les columnes de la taula que no tinguin coincidències. Seria útil en situacions on es volen comparar dues taules i es volen veure totes les dades, incloses les que no tenen correspondència en l'altra taula ens mostraria els nulls. 

-- b) Com es pot simular el mateix resultat a MySQL? Escriu la plantilla SQL genèrica per a dues taules genèriques A i B (no cal cap context concret).


-- Escenari 1: Empresa IT
-- Empresa del sector tecnològic. Conté les taules:
-- 
-- departament (id, nom, ubicacio, pressupost, telefon)
-- 
-- empleat     (id, nom, cognom, salari, data_alta, id_departament)
-- 
-- data_alta: data d'incorporació a l'empresa (tipus DATE)
-- id_departament: clau forana cap a departament (NOT NULL)
-- 
-- Pregunta 3 · [3 punts]
-- El departament de Recursos Humans de l'Empresa IT vol fer una auditoria del personal. Escriviu una consulta sobre la taula empleat que mostri per a cada empleat:
-- El nom complet (nom i cognom en una sola columna).
-- La data d'alta en format europeu DD/MM/YYYY, en una columna anomendada data_incorporacio.
-- L'any i el mes d'incorporació en columnes separades (any_incorporacio i mes_incorporacio).
-- El nombre d'anys complets que porta treballant a l'empresa, calculat a partir de la data d'avui, en una columna anomendada anys_antiguitat.
-- Ordena els resultats dels empleats més antics als més nous.
USE GestionProveedores;
SELECT 
    CONCAT(nom, ' ', cognom) AS nom_complet,
    DATE_FORMAT(data_alta, '%d/%m/%Y') AS data_incorporacio,
    YEAR(data_alta) AS any_incorporacio,
    MONTH(data_alta) AS mes_incorporacio,
    TIMESTAMPDIFF(YEAR, data_alta, CURDATE()) AS anys_antiguitat
FROM empleats
ORDER BY anys_antiguitat DESC, data_alta ASC;
-- 
-- Pregunta 12 · [3 punts] 
-- La cap de Personal de l'Empresa IT vol un directori actualitzat de tots els treballadors amb la informació del seu departament. Escriviu una consulta que mostri, per a cada empleat que estigui assignat a un departament, el seu nom complet (nom i cognom), el nom del departament on treballa i la ubicació del departament.
-- 
-- Ordena els resultats per nom de departament i, dins de cada departament, per cognom de l'empleat.
SELECT 
    CONCAT(e.nom, ' ', e.cognom) AS nom_complet,
    d.nom AS nom_departament,
    d.ubicacio AS ubicacio_departament
FROM empleats e
JOIN departaments d ON e.id_departament = d.id
ORDER BY d.nom ASC, e.cognom ASC;

-- Pregunta 13 · [3 punts]
-- L'empresa vol un informe de recursos humans que inclogui tots els departaments, fins i tot aquells que no tinguin cap empleat assignat. Escriviu una consulta que mostri per a cada departament: el nom del departament, la seva ubicació, el nombre d'empleats que té (si no en té cap, ha de mostrar 0) i el salari mitjà dels seus empleats (pot ser NULL si no en té cap).
-- 
-- Ordena per nombre d'empleats de major a menor i, en cas d'empat, per nom de departament.
SELECT 
    d.nom AS nombre_departament,
    d.ubicacio AS ubicacion_departament,
    COUNT(e.id) AS nombre_empleados,
    AVG(e.salari) AS salario_medio
FROM departaments d
LEFT JOIN empleats e ON d.id = e.id_departament
GROUP BY d.id
ORDER BY nombre_empleados DESC, nombre_departament ASC;


-- Pregunta 14 · [3 punts]
-- Arran d'una reestructuració interna, s'han creat nous departaments que han quedat sense empleats assignats. Escriviu una consulta que mostri únicament els departaments sense cap empleat: el nom del departament, la seva ubicació i el seu pressupost.
-- 
-- Pensa bé quin tipus d'unió cal usar i quina condició ha de tenir el filtre perquè funcioni correctament.







-- Escenari 2: Congrés TechSummit  ⚠️
-- ⚠️⚠️⚠️⚠️⚠️Podeu començar a fer les selects, però no podeu fer-lo servir fins que no fiqui les taules,!!!!!!⚠️⚠️⚠️⚠️
-- Gestió d'un congrés de tecnologia. Conté les taules:
-- 
-- dades_ponent (id, nom, cognom, empresa, ordinadors, rate, complex_rate)
-- 
-- ordinadors: nombre d'ordinadors assignats al ponent (valors: 0–4)
-- rate: valoració del ponent com a expert (valors enters: 5–10)
-- complex_rate: valoració ponderada (valors decimals: 5.0–10.0)
-- 
-- sessio (id, titol, hora, sala)
-- 
-- hora: hora d'inici de la sessió (tipus TIME)
-- 
-- Pregunta 1 · [3 punts]
-- El departament de comunicació del congrés TechSummit necessita generar etiquetes identificatives per als ponents. Escriviu una consulta sobre la taula dades_ponent que mostri les columnes següents:
-- 
-- codi_ponent: les 3 primeres lletres del cognom en majúscules, seguides de l'id del ponent completat amb zeros per l'esquerra fins a tenir 4 dígits.
-- Exemple: si el cognom és 'García' i l'id és 7, el codi ha de ser 'GAR0007'.
-- nom_complet: el nom i el cognom del ponent en format COGNOM, Nom, on el cognom va tot en majúscules, seguit d'una coma, un espai, i el nom amb la primera lletra en majúscula i la resta en minúscules.
-- El nom de l'empresa on treballa cada ponent.
-- Ordena els resultats alfabèticament per cognom.
SELECT 
    CONCAT(UPPER(SUBSTRING(cognom, 1, 3)), LPAD(id, 4, '0')) AS codigo_ponent,
    CONCAT(UPPER(cognom),', ', CONCAT(UCASE(LEFT(nom, 1)), LCASE(SUBSTRING(nom, 2)))) AS nombre_completo,
    empresa
FROM dades_ponent
ORDER BY cognom ASC;

-- Pregunta 2 · [3 punts]
-- El comitè organitzador vol analitzar les valoracions dels ponents amb diverses transformacions numèriques. Escriviu una consulta sobre dades_ponent que mostri per a cada ponent:
-- 
-- El nom i el cognom.
-- La valoració (rate) arrodonida a l'enter més proper.
-- La valoració complexa (complex_rate) truncada a 1 decimal.
-- La diferència entre el sostre (ceiling) del rate i el terra (floor) del complex_rate, en una columna anomenada diferencia.
-- Si el nombre d'ordinadors (ordinadors) és parell o senar: valors 'Parell' o 'Senar' en una columna anomenada paritat.
-- Mostra únicament els ponents que tinguin una valoració complexa superior a 0.
SELECT 
    CONCAT(nom, ' ', cognom) AS nombre_completo,
    ROUND(rate) AS rate_redondeado,
    TRUNCATE(complex_rate, 1) AS complex_rate_truncat,
    CEIL(rate) - FLOOR(complex_rate) AS diferencia,
    IF(ordinadors % 2 = 0, 'Parell', 'Senar') AS paridad
FROM dades_ponent
WHERE complex_rate > 0
ORDER BY nombre_completo ASC;


-- 
-- Pregunta 4 · [3 punts] 
-- El sistema de gestió vol classificar automàticament els ponents i el seu equipament. Escriviu una consulta sobre dades_ponent que mostri per a cada ponent:
-- 
-- El nom complet (nom i cognom en una sola columna).
-- La seva valoració (rate).
-- Una columna categoria amb la classificació del ponent:
-- 'Expert' si rate és 9 o 10
-- 'Avançat' si rate és 7 o 8
-- 'Intermedi' si rate és 5 o 6
-- Una columna equipament que indiqui la disponibilitat de material:
-- 'Molt equipat' si té 3 o més ordinadors
-- 'Equipat' si en té 1 o 2
-- 'Sense equip' si no en té cap
-- Ordena per categoria (Experts primers, Intermedis al final) i, dins de cada categoria, per valoració de major a menor.



-- Pregunta 5 · [3 punts]
-- La direcció del congrés TechSummit vol un resum de la participació per empresa. Escriviu una consulta sobre dades_ponent que mostri, per a cada empresa:
-- 
-- El nom de l'empresa.
-- El nombre de ponents que té al congrés.
-- La valoració mitjana dels seus ponents, arrodonida a 2 decimals.
-- La valoració màxima i la valoració mínima entre els seus ponents.
-- 
-- Ordena per nombre de ponents de major a menor; en cas d'empat, per nom d'empresa alfabèticament.
SELECT 
    empresa,
    COUNT(id) AS nombre_ponents,
    ROUND(AVG(complex_rate), 2) AS valoracion_media,
    MAX(complex_rate) AS valoracion_max,
    MIN(complex_rate) AS valoracion_min
FROM dades_ponent
GROUP BY empresa
ORDER BY nombre_ponents DESC, empresa ASC;
-- 
-- Pregunta 6 · [3 punts]
-- L'equip d'organització del congrés vol conèixer l'ocupació de les sales i el programa horari. Escriviu una consulta sobre la taula sessio que mostri, per a cada sala:
-- 
-- El nom de la sala.
-- El nombre de sessions programades en aquella sala.
-- L'hora de la primera sessió del dia (la més matinera).
-- L'hora de l'última sessió del dia (la més tardana).
-- Ordena els resultats per nombre de sessions de major a menor.
SELECT 
    sala,
    COUNT(id) AS nombre_sessiones,
    MIN(hora) AS primera_session,
    MAX(hora) AS ultima_session
FROM sessio
GROUP BY sala
ORDER BY nombre_sessiones DESC, sala ASC;
-- 
-- Pregunta 7 · [3 punts]
-- El comitè de qualitat vol identificar les empreses amb presència significativa i alta qualitat al congrés. Escriviu una consulta sobre dades_ponent que mostri el nom de l'empresa, el nombre de ponents i la valoració mitjana (arrodonida a 2 decimals), però únicament de les empreses que compleixin totes dues condicions de manera simultània:
-- 
-- Que tinguin més d'un ponent al congrés.
-- Que la valoració mitjana dels seus ponents sigui superior a 7.
-- Ordena per valoració mitjana de major a menor.
SELECT 
    empresa,
    COUNT(id) AS nombre_ponents,
    ROUND(AVG(complex_rate), 2) AS valoracio_mitja
FROM dades_ponent
GROUP BY empresa
HAVING COUNT(id) > 1 AND AVG(complex_rate) > 7
ORDER BY valoracio_mitja DESC, empresa ASC;
-- 
-- Pregunta 8 · [3 punts]
-- El director del congrés necessita un informe de representació empresarial en format compacte. Escriviu una consulta que, per a cada empresa, mostri:
-- 
-- El nom de l'empresa.
-- El nombre de ponents.
-- Una llista de tots els noms complets (nom + cognom) dels seus ponents en una sola columna (llista_ponents), separats pel text ' | ' i ordenats alfabèticament per cognom.
-- 
-- Ordena les empreses per ordre alfabètic del seu nom.
SELECT 
    empresa,
    COUNT(id) AS nombre_ponents,
    GROUP_CONCAT(CONCAT(nom, ' ', cognom) ORDER BY cognom) AS llista_ponents
FROM dades_ponent
GROUP BY empresa
ORDER BY empresa ASC;

-- Pregunta 9 · [3 punts]
-- La junta directiva vol un informe executiu complet per a la selecció d'empreses col·laboradores. Escriviu una consulta sobre dades_ponent que mostri per a cada empresa:
-- 
-- El nom de l'empresa.
-- El nombre de ponents.
-- La suma total d'ordinadors assignats a tots els seus ponents.
-- La valoració complexa (complex_rate) mitjana, truncada a 1 decimal.
-- Una columna classificacio que indiqui:
-- 'Premium' si l'empresa té més de 2 ponents i la valoració màxima és >= 9.
-- 'Risc' si la valoració mínima és < 6, independentment de la resta.
-- 'Estàndard' en qualsevol altre cas.
-- 
-- Mostra únicament les empreses amb almenys 2 ponents i una suma total d'ordinadors superior a 3. Ordena per nombre de ponents de major a menor i, en cas d'empat, per valoració complexa mitjana de major a menor.
SELECT 
    empresa,
    COUNT(id) AS nombre_ponents,
    SUM(ordinadors) AS total_ordinadores,
    TRUNCATE(AVG(complex_rate), 1) AS valoracion_mitja,
    CASE 
        WHEN COUNT(id) > 2 AND MAX(complex_rate) >= 9 THEN 'Premium'
        WHEN MIN(complex_rate) < 6 THEN 'Risc'
        ELSE 'Estàndard'
    END AS classificacion
FROM dades_ponent
GROUP BY empresa
HAVING COUNT(id) >= 2 AND SUM(ordinadors) > 3
ORDER BY nombre_ponents DESC, valoracion_mitja DESC;

-- Escenari 3 Plataforma de Cinema CineMax (cinemax)
-- Plataforma de streaming especialitzada en cinema independent. Conté les taules:
-- 
-- genere_cine (id, nom)
-- 
-- director    (id, nom, id_genere_cine, pais, any_debut, en_actiu)
-- 
-- pelicula    (id, titol, any_estrena, durada_min, taquilla, id_director)
-- 
-- en_actiu: indica si el director té producció activa (TINYINT: 1 = sí, 0 = no)
-- id_director a la taula pelicula: pot ser NULL (pel·lícules en producció sense director assignat)
-- taquilla: nombre total d'espectadors (INT)
-- Pregunta 15 · [3 punts]
-- La plataforma CineMax vol publicar a la seva web un catàleg complet de totes les pel·lícules de la col·lecció, incloses les que estan en fase de postproducció i encara no tenen director assignat. Escriviu una consulta que mostri, per a cada pel·lícula: el títol, l'any d'estrena, la durada en minuts i el nom del director. Si una pel·lícula no té director assignat, ha de mostrar el text 'Director per confirmar' a la columna del director.
-- Ordena per any d'estrena de més recent a més antic i, en cas d'empat, per títol alfabèticament.
SELECT 
    p.titol,
    p.any_estrena,
    p.durada_min,
    COALESCE(d.nom, 'Sin especificar') AS nombre_director
FROM pelicula p
LEFT JOIN director d ON p.id_director = d.id
ORDER BY p.any_estrena DESC, p.titol ASC;

-- Pregunta 16 · [3 punts]
-- El departament de continguts de CineMax vol analitzar el rendiment dels directors amb més producció. Escriviu una consulta que mostri, per a cada director: el seu nom, el nombre total de pel·lícules que ha dirigit i la suma total d'espectadors (taquilla) de totes les seves pel·lícules. Mostra únicament els directors que tinguin almenys 2 pel·lícules i una taquilla total superior a 0. Ordena per taquilla total de major a menor.
SELECT 
    d.nom AS nom_director,
    COUNT(p.id) AS nombre_peliculas,
    SUM(p.taquilla) AS taquilla_total
FROM director d
JOIN pelicula p ON d.id = p.id_director
GROUP BY d.id
HAVING COUNT(p.id) >= 2 AND SUM(p.taquilla) > 0
ORDER BY taquilla_total DESC, nom_director ASC;



-- Escenari 4 Federació Esportiva Catalana (esports)
-- Organisme que agrupa clubs i esportistes federats de Catalunya. Conté les taules:
-- 
-- modalitat  (id, nom)
-- 
-- club       (id, nom, localitat)
-- 
-- entrenador (id, nom, cognom, id_modalitat, num_llicencia, id_club)
-- 
-- esportista (id, nom, cognom, data_naix, num_federat, id_entrenador)
-- 
-- id_entrenador a la taula esportista: clau forana cap a entrenador (NOT NULL)

-- Pregunta 17 · [3 punts]
-- La Federació Esportiva Catalana necessita un directori complet de tots els entrenadors federats. Escriviu una consulta que mostri per a cada entrenador: el seu nom complet (nom i cognom), el nom de la seva modalitat esportiva, el nom del club on treballa i la localitat del club.
-- Ordena els resultats per nom de modalitat i, dins de cada modalitat, per cognom de l'entrenador.
SELECT 
    CONCAT(e.nom, ' ', e.cognom) AS nombre_completo,
    m.nom AS nombre_modalitat,
    c.nom AS nombre_club,
    c.localitat AS localidad_club
FROM entrenador e
JOIN modalitat m ON e.id_modalitat = m.id
JOIN club c ON e.id_club = c.id
ORDER BY m.nom ASC, e.cognom ASC;

-- Pregunta 18 · [3 punts]
-- La Federació vol analitzar la distribució de la càrrega de treball entre clubs i modalitats. Escriviu una consulta que mostri, per a cada combinació de modalitat esportiva i club: el nom de la modalitat, el nom del club, el nombre d'entrenadors d'aquella modalitat que hi treballen i el nombre total d'esportistes que entrenen. Mostra únicament les combinacions on el nombre total d'esportistes sigui superior a 3. Ordena per nombre d'esportistes de major a menor.
-- 
-- 
-- Rúbrica de correcció
-- Nivell
-- Descripció
-- Punts
-- Expert
-- La consulta s'executa sense errors i retorna exactament el resultat esperat (columnes correctes, valors correctes, ordre correcte si s'especifica).
-- 3
-- Avançat
-- La consulta no s'executa (error de sintaxi) però l'estructura i la lògica estan ben plantejades: taules correctes, clàusules adequades, lògica coherent. L'error és menor i corregible amb un petit canvi.
-- 1
-- Iniciat
-- La consulta no s'executa, o s'executa però retorna un resultat incorrecte o mal plantejat, o ambdues coses.
-- 0
-- 
-- 
-- Preguntes teòriques (P10, P11): s'aplica la mateixa escala valorant la correcció i completesa de l'explicació i, per a P11, la correcció de la plantilla SQL.
-- Puntuació total
-- Nota final = (punts obtinguts / 54) × 10
-- 
-- 
-- 
-- 
-- 
-- Preguntes
-- 18
-- Puntuació màxima per pregunta
-- 3 punts
-- Puntuació màxima total
-- 54 punts
-- Nota mínima per aprovar (5)
-- 27 punts
-- 
-- 
