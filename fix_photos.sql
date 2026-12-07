-- تحديث مسارات الصور بعد نقلها إلى الجذر (photos/xxx -> photo-xxx). شغّله مرة واحدة في SQL Editor.
update app_data
set data = replace(data::text, 'photos/', 'photo-')::jsonb
where data::text like '%photos/%';
select count(*) as "عدد السجلات المحدّثة" from app_data where data::text like '%photo-%';
