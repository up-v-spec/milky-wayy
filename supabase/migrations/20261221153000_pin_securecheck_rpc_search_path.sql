-- Pin the SECURITY DEFINER scanner RPC to an empty search_path.
-- All application objects are schema-qualified in the function body.
alter function public.persist_scan_with_results(
  text, text, text, text, timestamptz, timestamptz, integer, integer, text, jsonb, jsonb
) set search_path = '';
