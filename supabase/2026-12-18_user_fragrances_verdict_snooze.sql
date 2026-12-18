-- "Try again later" on the verdict card: when to ask again, synced across a member's devices.
alter table public.user_fragrances
  add column if not exists verdict_snooze_until timestamptz;
