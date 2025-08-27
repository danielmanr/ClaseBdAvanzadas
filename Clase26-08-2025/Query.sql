use estudiantes
SELECT * FROM clases;
SELECT c.id, c.NombreClase FROM clases c;

SELECT * FROM clases WHERE id > 3

SELECT * FROM persona p where p.FechaRegistro = '2025-08-22'

select * from persona

update persona set FechaRegistro = '2025-08-23' where idPersona = 5

SELECT * FROM persona ORDER BY Nombre ASC

SELECT * FROM persona LIMIT 2

SELECT * FROM persona WHERE nombre LIKE '%s';

SELECT * FROM persona WHERE nombre LIKE '%Torres';

update persona set Nombre = 'John Torres' where idPersona = 6

SELECT COUNT(*) FROM gestiontutorias

SELECT COUNT(*) FROM persona GROUP BY IdTipoIdentificacion


