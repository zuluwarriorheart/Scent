-- Replaces the star rating on a wear with three optional, non-scored answers.
-- Run this BEFORE deploying the matching App.jsx change, or wear loading will fail.
-- The old wears.rating column and its data are left untouched (no longer read or written).

alter table public.wears
  add column if not exists lasted   text check (lasted   in ('faded','hours','all_day')),
  add column if not exists presence text check (presence in ('close','noticeable','room')),
  add column if not exists felt     text check (felt     in ('loved','artistry','not_for_me'));
