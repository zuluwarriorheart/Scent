-- Optional reasons a member gives when marking a fragrance Dislike ("Not for me"). Private to the member.
-- dislike_notes: lower-cased note names they tapped. dislike_reasons: keys such as sweet, headache, faded.
-- The app falls back safely if these are missing, but run this before expecting reasons to be saved.
alter table public.user_fragrances
  add column if not exists dislike_notes   text[] not null default '{}',
  add column if not exists dislike_reasons text[] not null default '{}';
