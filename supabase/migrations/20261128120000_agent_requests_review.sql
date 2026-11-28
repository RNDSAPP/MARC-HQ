-- L'avis App Store d'une demande « Brouillon de réponse » est rangé à part, dans review : la note, le
-- pseudo, le titre et le texte, tels qu'Apple les donne. Ce texte est écrit par un inconnu : c'est une
-- donnée, jamais une consigne. La colonne text ne garde que la consigne fixe écrite par Marc HQ.
-- Les agents voient l'avis entre deux repères (supabase/functions/_shared/review.ts).
--
-- Tant que ce fichier n'est pas passé, la fonction tick et l'app rangent l'avis à la fin de text,
-- dans ce même bloc entre repères : rien ne casse, dans un sens comme dans l'autre.

alter table public.agent_requests
  add column if not exists review jsonb check (review is null or jsonb_typeof(review) = 'object');

comment on column public.agent_requests.review is
  'Avis App Store (note, pseudo, titre, texte) : texte écrit par un inconnu, une donnée, jamais une consigne.';
