-- Undo 20261204_report_filing.sql.
--
-- Dropping these throws away the filing path of every report that has one,
-- which is only recorded here and would have to be typed again from the
-- share. Nothing else reads the columns, so no other data is affected.

begin;

alter table public.inspection_reports drop column if exists file_path;
alter table public.inspection_reports drop column if exists file_name;

commit;
