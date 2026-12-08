-- Add a separate, administrator-managed Diocese Jobs classification.
-- Existing jobs remain general jobs by default; no existing records are changed.
alter table public.jobs
  add column if not exists is_diocese_job boolean not null default false;

create index if not exists jobs_diocese_public_listing_idx
  on public.jobs (is_diocese_job, status, created_at desc);
