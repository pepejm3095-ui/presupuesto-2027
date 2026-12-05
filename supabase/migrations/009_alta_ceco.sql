-- Alta, cambio de nombre y baja de departamentos (CECO) por administradores
alter table public.departamentos add constraint departamentos_codigo check (ceco ~ '^[A-Z0-9]{2,10}$'),
  add constraint departamentos_nombre check (length(trim(nombre)) > 0);
create policy "alta deptos" on public.departamentos for insert to authenticated with check (public.es_admin());
create policy "cambio deptos" on public.departamentos for update to authenticated using (public.es_admin()) with check (public.es_admin());
create policy "baja deptos" on public.departamentos for delete to authenticated using (public.es_admin());
create or replace function public.sello_depto() returns trigger
language plpgsql set search_path = '' as $$
begin
  if tg_op = 'UPDATE' then new.ceco := old.ceco; end if;
  new.ceco := upper(trim(new.ceco));
  new.nombre := upper(trim(new.nombre));
  return new;
end $$;
create trigger sello_depto before insert or update on public.departamentos for each row execute function public.sello_depto();
revoke execute on function public.sello_depto() from public, anon;
