-- IKB Tasks: record where a report is filed and what the file is called.
--
-- A report is saved into the project's own folder on the IKB share, e.g.
-- ...\Projects - Documents\10372_Alma\03_TEMPWRKS\01_WHC\INSP, and the path
-- is known when the report is written. Holding it on the report means it is
-- entered once rather than navigated to on every save, and it stays with the
-- report as a record of where the issued PDF went.
--
-- Two columns rather than one, because they are entered at different times
-- and used differently: the folder is the project's and barely changes
-- between reports, while the name belongs to the one PDF and is what the
-- save dialog is opened with.
--
-- Neither is validated here. A path is whatever Windows will take, the share
-- is remapped from time to time, and a stale path is still a useful record of
-- where a report was filed, so there is nothing for a constraint to usefully
-- reject. The page sanitises the name before it reaches a save dialog.
--
-- Nothing is backfilled: the 24 reports already written were filed by hand
-- and where each went is not recorded anywhere this migration could read.
--
-- Roll back with 20261204_report_filing_rollback.sql.

begin;

alter table public.inspection_reports add column if not exists file_path text default null;
alter table public.inspection_reports add column if not exists file_name text default null;

commit;
