-- AniVault 0.8: scambi privati espliciti. Eseguire in un nuovo progetto dedicato.
-- Non usare service_role nel browser. Configurare Auth con conferma email.
create table public.anivault_exchange (
  id bigint generated always as identity primary key,
  sender uuid not null references auth.users(id) on delete cascade,
  recipient uuid not null references auth.users(id) on delete cascade,
  payload jsonb not null,
  created_at timestamptz not null default now(),
  check (sender <> recipient),
  check (jsonb_typeof(payload) = 'object'),
  check (payload ? 'kind' and payload->>'kind' in ('anivault-social-profile','anivault-social-list','anivault-social-recommendation')),
  check (octet_length(payload::text) <= 1000000)
);
create index anivault_exchange_sender_idx on public.anivault_exchange(sender, created_at desc);
create index anivault_exchange_recipient_idx on public.anivault_exchange(recipient, created_at desc);
alter table public.anivault_exchange enable row level security;
revoke all on public.anivault_exchange from anon, authenticated;
grant select, insert, delete on public.anivault_exchange to authenticated;
grant usage, select on sequence public.anivault_exchange_id_seq to authenticated;
create policy "participants read" on public.anivault_exchange for select to authenticated using ((select auth.uid()) = sender or (select auth.uid()) = recipient);
create policy "sender inserts" on public.anivault_exchange for insert to authenticated with check ((select auth.uid()) = sender);
create policy "participants delete" on public.anivault_exchange for delete to authenticated using ((select auth.uid()) = sender or (select auth.uid()) = recipient);

-- 1.0: private explicit profile backup, one per authenticated account.
create table if not exists public.anivault_vault (
 owner uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null check (jsonb_typeof(payload)='object' and octet_length(payload::text)<=1000000),
 updated_at timestamptz not null default now()
);
alter table public.anivault_vault enable row level security;
revoke all on public.anivault_vault from anon, authenticated;
grant select, insert, update, delete on public.anivault_vault to authenticated;
create policy "vault owner select" on public.anivault_vault for select to authenticated using ((select auth.uid())=owner);
create policy "vault owner insert" on public.anivault_vault for insert to authenticated with check ((select auth.uid())=owner);
create policy "vault owner update" on public.anivault_vault for update to authenticated using ((select auth.uid())=owner) with check ((select auth.uid())=owner);
create policy "vault owner delete" on public.anivault_vault for delete to authenticated using ((select auth.uid())=owner);
