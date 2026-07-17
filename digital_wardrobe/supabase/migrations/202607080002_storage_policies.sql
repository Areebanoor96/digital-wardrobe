insert into storage.buckets (id, name, public)
values ('garments', 'garments', false)
on conflict (id) do nothing;

create policy "own garment photos" on storage.objects for all
using (bucket_id = 'garments' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'garments' and (storage.foldername(name))[1] = auth.uid()::text);
