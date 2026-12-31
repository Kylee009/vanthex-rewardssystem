-- Supabase/Postgres starting schema only. Review and harden policies before production.
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  ign text not null,
  player_uid text not null unique,
  vip_level int not null default 1 check (vip_level between 1 and 10),
  created_at timestamptz not null default now()
);
create table public.point_submissions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id),
  points int not null check (points > 0),
  proof_path text not null,
  source text not null default 'victory_game' check (source = 'victory_game'),
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  reviewed_by uuid references auth.users(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.reward_claims (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id),
  points_cost int not null check (points_cost > 0),
  diamonds int not null check (diamonds > 0),
  payout_provider text not null,
  payout_holder text not null,
  payout_account_encrypted text not null,
  payout_note text,
  status text not null default 'pending' check (status in ('pending','approved','rejected','paid')),
  reviewed_by uuid references auth.users(id),
  reviewed_at timestamptz,
  paid_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.point_balances (
  user_id uuid primary key references public.profiles(id),
  available_points bigint not null default 0 check (available_points >= 0),
  updated_at timestamptz not null default now()
);
create table public.reward_audit_log (
  id bigint generated always as identity primary key,
  actor_id uuid references auth.users(id),
  subject_user_id uuid references public.profiles(id),
  event_type text not null,
  record_id uuid,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
-- Enable RLS; add policies only after defining an admin role claim and secure RPC functions.
alter table public.profiles enable row level security;
alter table public.point_submissions enable row level security;
alter table public.reward_claims enable row level security;
alter table public.point_balances enable row level security;
alter table public.reward_audit_log enable row level security;
-- Intentionally no permissive policies are supplied. Configure authenticated-user and admin
-- policies plus SECURITY DEFINER RPCs for atomic claim reservation and admin review.
