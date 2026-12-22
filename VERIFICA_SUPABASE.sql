-- Eseguire nel SQL Editor del progetto Supabase usato da Ludo Gym App.
-- Prima verificare in Database > Tables > gym_tracker_data > Policies
-- che NON esistano policy permissive che consentano accesso a tutti gli utenti.

alter table public.gym_tracker_data enable row level security;

-- Queste policy consentono a ogni utente autenticato di operare esclusivamente
-- sulla riga il cui user_id coincide con il proprio auth.uid().
drop policy if exists "ludo_gym_select_own" on public.gym_tracker_data;
drop policy if exists "ludo_gym_insert_own" on public.gym_tracker_data;
drop policy if exists "ludo_gym_update_own" on public.gym_tracker_data;
drop policy if exists "ludo_gym_delete_own" on public.gym_tracker_data;

create policy "ludo_gym_select_own"
on public.gym_tracker_data for select to authenticated
using (auth.uid() = user_id);

create policy "ludo_gym_insert_own"
on public.gym_tracker_data for insert to authenticated
with check (auth.uid() = user_id);

create policy "ludo_gym_update_own"
on public.gym_tracker_data for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "ludo_gym_delete_own"
on public.gym_tracker_data for delete to authenticated
using (auth.uid() = user_id);

-- IMPORTANTE: le policy permissive si combinano con OR.
-- Eliminare o correggere eventuali policy preesistenti troppo permissive
-- (ad esempio USING (true) o accesso anonimo) prima di usare dati reali.
