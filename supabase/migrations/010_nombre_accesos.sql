-- Nombre de la persona en cada acceso (se muestra en el menú lateral)
alter table public.accesos add column if not exists nombre text
  check (nombre is null or length(trim(nombre)) between 1 and 80);
update public.accesos set nombre = 'José Manuel Jiménez Hernández' where email = 'administracion.finanzas@globaltech.com.mx';
update public.accesos set nombre = 'Yohan Alvarado' where email = 'contabilidad.general@globaltech.com.mx';
update public.accesos set nombre = 'Fernando Chan' where email = 'cumplimiento@globaltech.com.mx';
