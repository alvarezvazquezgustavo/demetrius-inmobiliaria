-- =========================================================
--  Demetrius Grupo Inmobiliario — Reseñas desde el panel del equipo
--  Ejecuta TODO este archivo en:
--  Supabase → SQL Editor → New query → pegar → Run
--
--  Requiere que ya se hayan ejecutado supabase/resenas.sql y supabase/propiedades.sql
--  (usa la función public.es_admin()).
--  Se puede volver a ejecutar sin perder datos.
--  Si algún día vuelves a ejecutar resenas.sql, ejecuta después este archivo otra vez:
--  resenas.sql quita los permisos de edición que este archivo da al administrador.
--
--  Qué hace:
--    1) Los ADMINISTRADORES activos del panel pueden ver todas las reseñas (también las que no
--       están publicadas), publicarlas o quitarlas de la página, responderlas y borrarlas.
--    2) Nadie puede cambiar el texto, el nombre ni la calificación de una reseña: solo las
--       columnas "aprobada" y "respuesta" (así lo prometen los Términos y Condiciones).
--    3) Los asesores y el público siguen viendo solo las reseñas publicadas.
-- =========================================================

-- 1) Largo máximo de la respuesta de Demetrius (1,000 caracteres).
--    "not valid": no revisa las respuestas que ya existen, solo las nuevas o las que se cambien.
do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'resenas_respuesta_largo' and conrelid = 'public.resenas'::regclass
  ) then
    alter table public.resenas
      add constraint resenas_respuesta_largo
      check (respuesta is null or char_length(respuesta) <= 1000) not valid;
  end if;
end;
$$;

-- 2) Reglas de seguridad (Row Level Security) para el administrador
drop policy if exists "Admin: ver todas las reseñas" on public.resenas;
create policy "Admin: ver todas las reseñas"
  on public.resenas for select
  to authenticated
  using ((select public.es_admin()));

drop policy if exists "Admin: publicar y responder reseñas" on public.resenas;
create policy "Admin: publicar y responder reseñas"
  on public.resenas for update
  to authenticated
  using ((select public.es_admin()))
  with check ((select public.es_admin()));

drop policy if exists "Admin: borrar reseñas" on public.resenas;
create policy "Admin: borrar reseñas"
  on public.resenas for delete
  to authenticated
  using ((select public.es_admin()));

-- 3) Permisos: las cuentas del panel solo pueden cambiar estas dos columnas
--    (las reglas de arriba dejan que solo el administrador lo haga).
--    El público (anon) sigue sin poder editar ni borrar.
grant update (aprobada, respuesta) on public.resenas to authenticated;
grant delete on public.resenas to authenticated;
