-- Journal brut des webhooks reçus (WhatsApp/Meta) : audit, diagnostic, réponses des clients.
-- Seuls les événements dont la signature est valide y sont écrits, par le serveur (clé service).

create table public.webhook_events (
  id bigserial primary key,
  source text not null,
  payload jsonb not null,
  received_at timestamptz not null default now()
);
create index on public.webhook_events (source, received_at desc);

alter table public.webhook_events enable row level security;
-- Aucune politique : ni lecture ni écriture pour les utilisateurs ; la clé service passe outre la RLS.
