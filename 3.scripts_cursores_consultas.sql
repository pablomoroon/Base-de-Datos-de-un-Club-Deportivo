-- Socios y no socios que estan apuntados a alguna escuela

SELECT usuarios.nombre, usuarios.apellido1, usuarios.apellido2, cursos.nombre, 'Socio' AS Suscripcion FROM usuarios
JOIN socios ON usuarios.id = socios.usuarioId
JOIN pagoscursos ON socios.id = pagoscursos.socioId
JOIN cursos ON pagoscursos.cursoId = cursos.id

UNION 

SELECT usuarios.nombre, usuarios.apellido1, usuarios.apellido2, cursos.nombre, 'No socio' AS Suscripcion FROM usuarios
JOIN nosocios ON usuarios.id = nosocios.usuarioId
JOIN pagoscursos ON nosocios.id = pagoscursos.noSocioId
JOIN cursos ON pagoscursos.cursoId = cursos.id;