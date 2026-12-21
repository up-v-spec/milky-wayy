-- MILKY WAY / shared project: optimize legacy SecureCheck row-level security.
-- Applied to project ztmjdtysyiplehjsjrev on 2026-12-21.
-- Keep these tables available only to authenticated owners and evaluate auth.uid()
-- once per statement instead of once per candidate row.

begin;
alter policy profiles_select_own on public.profiles to authenticated using (id = (select auth.uid()));
alter policy profiles_update_own on public.profiles to authenticated using (id = (select auth.uid())) with check (id = (select auth.uid()));
alter policy scans_select_own on public.scans to authenticated using (user_id = (select auth.uid()));
alter policy scans_insert_own on public.scans to authenticated with check (user_id = (select auth.uid()));
alter policy scans_update_own on public.scans to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
alter policy scans_delete_own on public.scans to authenticated using (user_id = (select auth.uid()));
alter policy findings_select_own on public.findings to authenticated using (
  exists (select 1 from public.scans s where s.id = findings.scan_id and s.user_id = (select auth.uid()))
);
alter policy summaries_select_own on public.scan_category_summaries to authenticated using (
  exists (select 1 from public.scans s where s.id = scan_category_summaries.scan_id and s.user_id = (select auth.uid()))
);
alter policy subscriptions_select_own on public.subscriptions to authenticated using (user_id = (select auth.uid()));
alter policy usage_select_own on public.scan_usage_events to authenticated using (user_id = (select auth.uid()));
commit;
