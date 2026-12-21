-- Cover foreign-key lookups used by project/job/scan cleanup and joins.
create index if not exists mw_jobs_project_id_idx on public.mw_jobs(project_id);
create index if not exists mw_usage_events_job_id_idx on public.mw_usage_events(job_id);
create index if not exists scan_usage_events_scan_id_idx on public.scan_usage_events(scan_id);
