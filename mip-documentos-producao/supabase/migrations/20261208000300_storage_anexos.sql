-- 003: Bucket de anexos (Storage)
insert into storage.buckets (id, name, public)
values ('documentos', 'documentos', true)
on conflict (id) do nothing;

drop policy if exists "anexos_demo" on storage.objects;

create policy "anexos_ler"    on storage.objects for select using (bucket_id = 'documentos');
create policy "anexos_enviar" on storage.objects for insert to authenticated with check (bucket_id = 'documentos');
create policy "anexos_apagar" on storage.objects for delete to authenticated using (bucket_id = 'documentos' and is_gestor());
