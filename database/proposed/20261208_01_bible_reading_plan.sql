-- PROPOSED ONLY. The owner reviews and applies this manually, then regenerates
-- database.types.ts against the intended project. No live change is made here.
-- Source: owner-supplied Joni and Friends / Back to the Bible 2019 schedule.
-- The same 365 month/day assignments repeat each year; February 29 is neutral.

begin;

create table public.bible_plan_schedule (
  month smallint not null check (month between 1 and 12),
  day smallint not null check (day between 1 and 31),
  source_reading text not null,
  passages jsonb not null check (jsonb_typeof(passages) = 'array'),
  primary key (month, day)
);

alter table public.bible_plan_schedule enable row level security;
create policy bible_plan_schedule_read on public.bible_plan_schedule
  for select to authenticated using (true);
revoke all on public.bible_plan_schedule from public, anon, authenticated;
grant select on public.bible_plan_schedule to authenticated;

insert into public.bible_plan_schedule (month, day, source_reading, passages)
values
  (1, 1, 'Genesis 1-3', '["Genesis 1","Genesis 2","Genesis 3"]'::jsonb),
  (1, 2, 'Genesis 4-7', '["Genesis 4","Genesis 5","Genesis 6","Genesis 7"]'::jsonb),
  (1, 3, 'Genesis 8-11', '["Genesis 8","Genesis 9","Genesis 10","Genesis 11"]'::jsonb),
  (1, 4, 'Job 1-5', '["Job 1","Job 2","Job 3","Job 4","Job 5"]'::jsonb),
  (1, 5, 'Job 6-9', '["Job 6","Job 7","Job 8","Job 9"]'::jsonb),
  (1, 6, 'Job 10-13', '["Job 10","Job 11","Job 12","Job 13"]'::jsonb),
  (1, 7, 'Job 14-16', '["Job 14","Job 15","Job 16"]'::jsonb),
  (1, 8, 'Job 17-20', '["Job 17","Job 18","Job 19","Job 20"]'::jsonb),
  (1, 9, 'Job 21-23', '["Job 21","Job 22","Job 23"]'::jsonb),
  (1, 10, 'Job 24-28', '["Job 24","Job 25","Job 26","Job 27","Job 28"]'::jsonb),
  (1, 11, 'Job 29-31', '["Job 29","Job 30","Job 31"]'::jsonb),
  (1, 12, 'Job 32-34', '["Job 32","Job 33","Job 34"]'::jsonb),
  (1, 13, 'Job 35-37', '["Job 35","Job 36","Job 37"]'::jsonb),
  (1, 14, 'Job 38-39', '["Job 38","Job 39"]'::jsonb),
  (1, 15, 'Job 40-42', '["Job 40","Job 41","Job 42"]'::jsonb),
  (1, 16, 'Genesis 12-15', '["Genesis 12","Genesis 13","Genesis 14","Genesis 15"]'::jsonb),
  (1, 17, 'Genesis 16-18', '["Genesis 16","Genesis 17","Genesis 18"]'::jsonb),
  (1, 18, 'Genesis 19-21', '["Genesis 19","Genesis 20","Genesis 21"]'::jsonb),
  (1, 19, 'Genesis 22-24', '["Genesis 22","Genesis 23","Genesis 24"]'::jsonb),
  (1, 20, 'Genesis 25-26', '["Genesis 25","Genesis 26"]'::jsonb),
  (1, 21, 'Genesis 27-29', '["Genesis 27","Genesis 28","Genesis 29"]'::jsonb),
  (1, 22, 'Genesis 30-31', '["Genesis 30","Genesis 31"]'::jsonb),
  (1, 23, 'Genesis 32-34', '["Genesis 32","Genesis 33","Genesis 34"]'::jsonb),
  (1, 24, 'Genesis 35-37', '["Genesis 35","Genesis 36","Genesis 37"]'::jsonb),
  (1, 25, 'Genesis 38-40', '["Genesis 38","Genesis 39","Genesis 40"]'::jsonb),
  (1, 26, 'Genesis 41-42', '["Genesis 41","Genesis 42"]'::jsonb),
  (1, 27, 'Genesis 43-45', '["Genesis 43","Genesis 44","Genesis 45"]'::jsonb),
  (1, 28, 'Genesis 46-47', '["Genesis 46","Genesis 47"]'::jsonb),
  (1, 29, 'Genesis 48-50', '["Genesis 48","Genesis 49","Genesis 50"]'::jsonb),
  (1, 30, 'Exodus 1-3', '["Exodus 1","Exodus 2","Exodus 3"]'::jsonb),
  (1, 31, 'Exodus 4-6', '["Exodus 4","Exodus 5","Exodus 6"]'::jsonb),
  (2, 1, 'Exodus 7-9', '["Exodus 7","Exodus 8","Exodus 9"]'::jsonb),
  (2, 2, 'Exodus 10-12', '["Exodus 10","Exodus 11","Exodus 12"]'::jsonb),
  (2, 3, 'Exodus 13-15', '["Exodus 13","Exodus 14","Exodus 15"]'::jsonb),
  (2, 4, 'Exodus 16-18', '["Exodus 16","Exodus 17","Exodus 18"]'::jsonb),
  (2, 5, 'Exodus 19-21', '["Exodus 19","Exodus 20","Exodus 21"]'::jsonb),
  (2, 6, 'Exodus 22-24', '["Exodus 22","Exodus 23","Exodus 24"]'::jsonb),
  (2, 7, 'Exodus 25-27', '["Exodus 25","Exodus 26","Exodus 27"]'::jsonb),
  (2, 8, 'Exodus 28-29', '["Exodus 28","Exodus 29"]'::jsonb),
  (2, 9, 'Exodus 30-32', '["Exodus 30","Exodus 31","Exodus 32"]'::jsonb),
  (2, 10, 'Exodus 33-35', '["Exodus 33","Exodus 34","Exodus 35"]'::jsonb),
  (2, 11, 'Exodus 36-38', '["Exodus 36","Exodus 37","Exodus 38"]'::jsonb),
  (2, 12, 'Exodus 39-40', '["Exodus 39","Exodus 40"]'::jsonb),
  (2, 13, 'Leviticus 1-4', '["Leviticus 1","Leviticus 2","Leviticus 3","Leviticus 4"]'::jsonb),
  (2, 14, 'Leviticus 5-7', '["Leviticus 5","Leviticus 6","Leviticus 7"]'::jsonb),
  (2, 15, 'Leviticus 8-10', '["Leviticus 8","Leviticus 9","Leviticus 10"]'::jsonb),
  (2, 16, 'Leviticus 11-13', '["Leviticus 11","Leviticus 12","Leviticus 13"]'::jsonb),
  (2, 17, 'Leviticus 14-15', '["Leviticus 14","Leviticus 15"]'::jsonb),
  (2, 18, 'Leviticus 16-18', '["Leviticus 16","Leviticus 17","Leviticus 18"]'::jsonb),
  (2, 19, 'Leviticus 19-21', '["Leviticus 19","Leviticus 20","Leviticus 21"]'::jsonb),
  (2, 20, 'Leviticus 22-23', '["Leviticus 22","Leviticus 23"]'::jsonb),
  (2, 21, 'Leviticus 24-25', '["Leviticus 24","Leviticus 25"]'::jsonb),
  (2, 22, 'Leviticus 26-27', '["Leviticus 26","Leviticus 27"]'::jsonb),
  (2, 23, 'Numbers 1-2', '["Numbers 1","Numbers 2"]'::jsonb),
  (2, 24, 'Numbers 3-4', '["Numbers 3","Numbers 4"]'::jsonb),
  (2, 25, 'Numbers 5-6', '["Numbers 5","Numbers 6"]'::jsonb),
  (2, 26, 'Numbers 7', '["Numbers 7"]'::jsonb),
  (2, 27, 'Numbers 8-10', '["Numbers 8","Numbers 9","Numbers 10"]'::jsonb),
  (2, 28, 'Numbers 11-13', '["Numbers 11","Numbers 12","Numbers 13"]'::jsonb),
  (3, 1, 'Numbers 14-15; Psalm 90', '["Numbers 14","Numbers 15","Psalm 90"]'::jsonb),
  (3, 2, 'Numbers 16-17', '["Numbers 16","Numbers 17"]'::jsonb),
  (3, 3, 'Numbers 18-20', '["Numbers 18","Numbers 19","Numbers 20"]'::jsonb),
  (3, 4, 'Numbers 21-22', '["Numbers 21","Numbers 22"]'::jsonb),
  (3, 5, 'Numbers 23-25', '["Numbers 23","Numbers 24","Numbers 25"]'::jsonb),
  (3, 6, 'Numbers 26-27', '["Numbers 26","Numbers 27"]'::jsonb),
  (3, 7, 'Numbers 28-30', '["Numbers 28","Numbers 29","Numbers 30"]'::jsonb),
  (3, 8, 'Numbers 31-32', '["Numbers 31","Numbers 32"]'::jsonb),
  (3, 9, 'Numbers 33-34', '["Numbers 33","Numbers 34"]'::jsonb),
  (3, 10, 'Numbers 35-36', '["Numbers 35","Numbers 36"]'::jsonb),
  (3, 11, 'Deuteronomy 1-2', '["Deuteronomy 1","Deuteronomy 2"]'::jsonb),
  (3, 12, 'Deuteronomy 3-4', '["Deuteronomy 3","Deuteronomy 4"]'::jsonb),
  (3, 13, 'Deuteronomy 5-7', '["Deuteronomy 5","Deuteronomy 6","Deuteronomy 7"]'::jsonb),
  (3, 14, 'Deuteronomy 8-10', '["Deuteronomy 8","Deuteronomy 9","Deuteronomy 10"]'::jsonb),
  (3, 15, 'Deuteronomy 11-13', '["Deuteronomy 11","Deuteronomy 12","Deuteronomy 13"]'::jsonb),
  (3, 16, 'Deuteronomy 14-16', '["Deuteronomy 14","Deuteronomy 15","Deuteronomy 16"]'::jsonb),
  (3, 17, 'Deuteronomy 17-20', '["Deuteronomy 17","Deuteronomy 18","Deuteronomy 19","Deuteronomy 20"]'::jsonb),
  (3, 18, 'Deuteronomy 21-23', '["Deuteronomy 21","Deuteronomy 22","Deuteronomy 23"]'::jsonb),
  (3, 19, 'Deuteronomy 24-27', '["Deuteronomy 24","Deuteronomy 25","Deuteronomy 26","Deuteronomy 27"]'::jsonb),
  (3, 20, 'Deuteronomy 28-29', '["Deuteronomy 28","Deuteronomy 29"]'::jsonb),
  (3, 21, 'Deuteronomy 30-31', '["Deuteronomy 30","Deuteronomy 31"]'::jsonb),
  (3, 22, 'Deuteronomy 32-34; Psalm 91', '["Deuteronomy 32","Deuteronomy 33","Deuteronomy 34","Psalm 91"]'::jsonb),
  (3, 23, 'Joshua 1-4', '["Joshua 1","Joshua 2","Joshua 3","Joshua 4"]'::jsonb),
  (3, 24, 'Joshua 5-8', '["Joshua 5","Joshua 6","Joshua 7","Joshua 8"]'::jsonb),
  (3, 25, 'Joshua 9-11', '["Joshua 9","Joshua 10","Joshua 11"]'::jsonb),
  (3, 26, 'Joshua 12-15', '["Joshua 12","Joshua 13","Joshua 14","Joshua 15"]'::jsonb),
  (3, 27, 'Joshua 16-18', '["Joshua 16","Joshua 17","Joshua 18"]'::jsonb),
  (3, 28, 'Joshua 19-21', '["Joshua 19","Joshua 20","Joshua 21"]'::jsonb),
  (3, 29, 'Joshua 22-24', '["Joshua 22","Joshua 23","Joshua 24"]'::jsonb),
  (3, 30, 'Judges 1-2', '["Judges 1","Judges 2"]'::jsonb),
  (3, 31, 'Judges 3-5', '["Judges 3","Judges 4","Judges 5"]'::jsonb),
  (4, 1, 'Judges 6-7', '["Judges 6","Judges 7"]'::jsonb),
  (4, 2, 'Judges 8-9', '["Judges 8","Judges 9"]'::jsonb),
  (4, 3, 'Judges 10-12', '["Judges 10","Judges 11","Judges 12"]'::jsonb),
  (4, 4, 'Judges 13-15', '["Judges 13","Judges 14","Judges 15"]'::jsonb),
  (4, 5, 'Judges 16-18', '["Judges 16","Judges 17","Judges 18"]'::jsonb),
  (4, 6, 'Judges 19-21', '["Judges 19","Judges 20","Judges 21"]'::jsonb),
  (4, 7, 'Ruth 1-4', '["Ruth 1","Ruth 2","Ruth 3","Ruth 4"]'::jsonb),
  (4, 8, '1 Samuel 1-3', '["1 Samuel 1","1 Samuel 2","1 Samuel 3"]'::jsonb),
  (4, 9, '1 Samuel 4-8', '["1 Samuel 4","1 Samuel 5","1 Samuel 6","1 Samuel 7","1 Samuel 8"]'::jsonb),
  (4, 10, '1 Samuel 9-12', '["1 Samuel 9","1 Samuel 10","1 Samuel 11","1 Samuel 12"]'::jsonb),
  (4, 11, '1 Samuel 13-14', '["1 Samuel 13","1 Samuel 14"]'::jsonb),
  (4, 12, '1 Samuel 15-17', '["1 Samuel 15","1 Samuel 16","1 Samuel 17"]'::jsonb),
  (4, 13, '1 Samuel 18-20; Psalm 11, 59', '["1 Samuel 18","1 Samuel 19","1 Samuel 20","Psalm 11","Psalm 59"]'::jsonb),
  (4, 14, '1 Samuel 21-24', '["1 Samuel 21","1 Samuel 22","1 Samuel 23","1 Samuel 24"]'::jsonb),
  (4, 15, 'Psalm 7, 27, 31, 34, 52', '["Psalm 7","Psalm 27","Psalm 31","Psalm 34","Psalm 52"]'::jsonb),
  (4, 16, 'Psalm 56, 120, 140-142', '["Psalm 56","Psalm 120","Psalm 140","Psalm 141","Psalm 142"]'::jsonb),
  (4, 17, '1 Samuel 25-27', '["1 Samuel 25","1 Samuel 26","1 Samuel 27"]'::jsonb),
  (4, 18, 'Psalm 17, 35, 54, 63', '["Psalm 17","Psalm 35","Psalm 54","Psalm 63"]'::jsonb),
  (4, 19, '1 Samuel 28-31; Psalm 18', '["1 Samuel 28","1 Samuel 29","1 Samuel 30","1 Samuel 31","Psalm 18"]'::jsonb),
  (4, 20, 'Psalm 121, 123-125, 128-130', '["Psalm 121","Psalm 123","Psalm 124","Psalm 125","Psalm 128","Psalm 129","Psalm 130"]'::jsonb),
  (4, 21, '2 Samuel 1-4', '["2 Samuel 1","2 Samuel 2","2 Samuel 3","2 Samuel 4"]'::jsonb),
  (4, 22, 'Psalm 6, 8-10, 14, 16, 19, 21', '["Psalm 6","Psalm 8","Psalm 9","Psalm 10","Psalm 14","Psalm 16","Psalm 19","Psalm 21"]'::jsonb),
  (4, 23, '1 Chronicles 1-2', '["1 Chronicles 1","1 Chronicles 2"]'::jsonb),
  (4, 24, 'Psalm 43-45, 49, 84-85, 87', '["Psalm 43","Psalm 44","Psalm 45","Psalm 49","Psalm 84","Psalm 85","Psalm 87"]'::jsonb),
  (4, 25, '1 Chronicles 3-5', '["1 Chronicles 3","1 Chronicles 4","1 Chronicles 5"]'::jsonb),
  (4, 26, 'Psalm 73, 77-78', '["Psalm 73","Psalm 77","Psalm 78"]'::jsonb),
  (4, 27, '1 Chronicles 6', '["1 Chronicles 6"]'::jsonb),
  (4, 28, 'Psalm 81, 88, 92-93', '["Psalm 81","Psalm 88","Psalm 92","Psalm 93"]'::jsonb),
  (4, 29, '1 Chronicles 7-10', '["1 Chronicles 7","1 Chronicles 8","1 Chronicles 9","1 Chronicles 10"]'::jsonb),
  (4, 30, 'Psalm 102-104', '["Psalm 102","Psalm 103","Psalm 104"]'::jsonb),
  (5, 1, '2 Samuel 5:1-10; 1 Chronicles 11-12', '["2 Samuel 5:1-10","1 Chronicles 11","1 Chronicles 12"]'::jsonb),
  (5, 2, 'Psalm 133', '["Psalm 133"]'::jsonb),
  (5, 3, 'Psalm 106-107', '["Psalm 106","Psalm 107"]'::jsonb),
  (5, 4, '2 Samuel 5:11-25; 2 Samuel 6:1-23; 1 Chronicles 13-16', '["2 Samuel 5:11-25","2 Samuel 6:1-23","1 Chronicles 13","1 Chronicles 14","1 Chronicles 15","1 Chronicles 16"]'::jsonb),
  (5, 5, 'Psalm 1-2, 15, 22-24, 47, 68', '["Psalm 1","Psalm 2","Psalm 15","Psalm 22","Psalm 23","Psalm 24","Psalm 47","Psalm 68"]'::jsonb),
  (5, 6, 'Psalm 89, 96, 100, 101, 105, 132', '["Psalm 89","Psalm 96","Psalm 100","Psalm 101","Psalm 105","Psalm 132"]'::jsonb),
  (5, 7, '2 Samuel 7; 1 Chronicles 17', '["2 Samuel 7","1 Chronicles 17"]'::jsonb),
  (5, 8, 'Psalm 25, 29, 33, 36, 39', '["Psalm 25","Psalm 29","Psalm 33","Psalm 36","Psalm 39"]'::jsonb),
  (5, 9, '2 Samuel 8-9; 1 Chronicles 18', '["2 Samuel 8","2 Samuel 9","1 Chronicles 18"]'::jsonb),
  (5, 10, 'Psalm 50, 53, 60, 75', '["Psalm 50","Psalm 53","Psalm 60","Psalm 75"]'::jsonb),
  (5, 11, '2 Samuel 10; 1 Chronicles 19; Psalm 20', '["2 Samuel 10","1 Chronicles 19","Psalm 20"]'::jsonb),
  (5, 12, 'Psalm 65-67, 69-70', '["Psalm 65","Psalm 66","Psalm 67","Psalm 69","Psalm 70"]'::jsonb),
  (5, 13, '2 Samuel 11-12; 1 Chronicles 20', '["2 Samuel 11","2 Samuel 12","1 Chronicles 20"]'::jsonb),
  (5, 14, 'Psalm 32, 51, 86, 122', '["Psalm 32","Psalm 51","Psalm 86","Psalm 122"]'::jsonb),
  (5, 15, '2 Samuel 13-15', '["2 Samuel 13","2 Samuel 14","2 Samuel 15"]'::jsonb),
  (5, 16, 'Psalm 3-4, 12-13, 28, 55', '["Psalm 3","Psalm 4","Psalm 12","Psalm 13","Psalm 28","Psalm 55"]'::jsonb),
  (5, 17, '2 Samuel 16-18', '["2 Samuel 16","2 Samuel 17","2 Samuel 18"]'::jsonb),
  (5, 18, 'Psalm 26, 40, 58, 61-62, 64', '["Psalm 26","Psalm 40","Psalm 58","Psalm 61","Psalm 62","Psalm 64"]'::jsonb),
  (5, 19, '2 Samuel 19-21', '["2 Samuel 19","2 Samuel 20","2 Samuel 21"]'::jsonb),
  (5, 20, 'Psalm 5, 38, 41-42', '["Psalm 5","Psalm 38","Psalm 41","Psalm 42"]'::jsonb),
  (5, 21, '2 Samuel 22-23; Psalm 57', '["2 Samuel 22","2 Samuel 23","Psalm 57"]'::jsonb),
  (5, 22, 'Psalm 95, 97-99', '["Psalm 95","Psalm 97","Psalm 98","Psalm 99"]'::jsonb),
  (5, 23, '2 Samuel 24; 1 Chronicles 21-22; Psalm 30', '["2 Samuel 24","1 Chronicles 21","1 Chronicles 22","Psalm 30"]'::jsonb),
  (5, 24, 'Psalm 108-110', '["Psalm 108","Psalm 109","Psalm 110"]'::jsonb),
  (5, 25, '1 Chronicles 23-25', '["1 Chronicles 23","1 Chronicles 24","1 Chronicles 25"]'::jsonb),
  (5, 26, 'Psalm 131, 138-139, 143-145', '["Psalm 131","Psalm 138","Psalm 139","Psalm 143","Psalm 144","Psalm 145"]'::jsonb),
  (5, 27, '1 Chronicles 26-29; Psalm 127', '["1 Chronicles 26","1 Chronicles 27","1 Chronicles 28","1 Chronicles 29","Psalm 127"]'::jsonb),
  (5, 28, 'Psalm 111-118', '["Psalm 111","Psalm 112","Psalm 113","Psalm 114","Psalm 115","Psalm 116","Psalm 117","Psalm 118"]'::jsonb),
  (5, 29, '1 Kings 1-2; Psalm 37, 71, 94', '["1 Kings 1","1 Kings 2","Psalm 37","Psalm 71","Psalm 94"]'::jsonb),
  (5, 30, 'Psalm 119:1-88', '["Psalm 119:1-88"]'::jsonb),
  (5, 31, '1 Kings 3-4; 2 Chronicles 1; Psalm 72', '["1 Kings 3","1 Kings 4","2 Chronicles 1","Psalm 72"]'::jsonb),
  (6, 1, 'Psalm 119:89-176', '["Psalm 119:89-176"]'::jsonb),
  (6, 2, 'Song of Solomon 1-8', '["Song of Solomon 1","Song of Solomon 2","Song of Solomon 3","Song of Solomon 4","Song of Solomon 5","Song of Solomon 6","Song of Solomon 7","Song of Solomon 8"]'::jsonb),
  (6, 3, 'Proverbs 1-3', '["Proverbs 1","Proverbs 2","Proverbs 3"]'::jsonb),
  (6, 4, 'Proverbs 4-6', '["Proverbs 4","Proverbs 5","Proverbs 6"]'::jsonb),
  (6, 5, 'Proverbs 7-9', '["Proverbs 7","Proverbs 8","Proverbs 9"]'::jsonb),
  (6, 6, 'Proverbs 10-12', '["Proverbs 10","Proverbs 11","Proverbs 12"]'::jsonb),
  (6, 7, 'Proverbs 13-15', '["Proverbs 13","Proverbs 14","Proverbs 15"]'::jsonb),
  (6, 8, 'Proverbs 16-18', '["Proverbs 16","Proverbs 17","Proverbs 18"]'::jsonb),
  (6, 9, 'Proverbs 19-21', '["Proverbs 19","Proverbs 20","Proverbs 21"]'::jsonb),
  (6, 10, 'Proverbs 22-24', '["Proverbs 22","Proverbs 23","Proverbs 24"]'::jsonb),
  (6, 11, '1 Kings 5-6; 2 Chronicles 2-3', '["1 Kings 5","1 Kings 6","2 Chronicles 2","2 Chronicles 3"]'::jsonb),
  (6, 12, '1 Kings 7; 2 Chronicles 4', '["1 Kings 7","2 Chronicles 4"]'::jsonb),
  (6, 13, '1 Kings 8; 2 Chronicles 5', '["1 Kings 8","2 Chronicles 5"]'::jsonb),
  (6, 14, '2 Chronicles 6-7; Psalm 136', '["2 Chronicles 6","2 Chronicles 7","Psalm 136"]'::jsonb),
  (6, 15, 'Psalm 134, 146-150', '["Psalm 134","Psalm 146","Psalm 147","Psalm 148","Psalm 149","Psalm 150"]'::jsonb),
  (6, 16, '1 Kings 9; 2 Chronicles 8', '["1 Kings 9","2 Chronicles 8"]'::jsonb),
  (6, 17, 'Proverbs 25-26', '["Proverbs 25","Proverbs 26"]'::jsonb),
  (6, 18, 'Proverbs 27-29', '["Proverbs 27","Proverbs 28","Proverbs 29"]'::jsonb),
  (6, 19, 'Ecclesiastes 1-6', '["Ecclesiastes 1","Ecclesiastes 2","Ecclesiastes 3","Ecclesiastes 4","Ecclesiastes 5","Ecclesiastes 6"]'::jsonb),
  (6, 20, 'Ecclesiastes 7-12', '["Ecclesiastes 7","Ecclesiastes 8","Ecclesiastes 9","Ecclesiastes 10","Ecclesiastes 11","Ecclesiastes 12"]'::jsonb),
  (6, 21, '1 Kings 10-11; 2 Chronicles 9', '["1 Kings 10","1 Kings 11","2 Chronicles 9"]'::jsonb),
  (6, 22, 'Proverbs 30-31', '["Proverbs 30","Proverbs 31"]'::jsonb),
  (6, 23, '1 Kings 12-14', '["1 Kings 12","1 Kings 13","1 Kings 14"]'::jsonb),
  (6, 24, '2 Chronicles 10-12', '["2 Chronicles 10","2 Chronicles 11","2 Chronicles 12"]'::jsonb),
  (6, 25, '1 Kings 15:1-24; 2 Chronicles 13-16', '["1 Kings 15:1-24","2 Chronicles 13","2 Chronicles 14","2 Chronicles 15","2 Chronicles 16"]'::jsonb),
  (6, 26, '1 Kings 15:25-34; 1 Kings 16:1-34; 2 Chronicles 17', '["1 Kings 15:25-34","1 Kings 16:1-34","2 Chronicles 17"]'::jsonb),
  (6, 27, '1 Kings 17-19', '["1 Kings 17","1 Kings 18","1 Kings 19"]'::jsonb),
  (6, 28, '1 Kings 20-21', '["1 Kings 20","1 Kings 21"]'::jsonb),
  (6, 29, '1 Kings 22; 2 Chronicles 18', '["1 Kings 22","2 Chronicles 18"]'::jsonb),
  (6, 30, '2 Chronicles 19-23', '["2 Chronicles 19","2 Chronicles 20","2 Chronicles 21","2 Chronicles 22","2 Chronicles 23"]'::jsonb),
  (7, 1, 'Obadiah; Psalm 82-83', '["Obadiah 1","Psalm 82","Psalm 83"]'::jsonb),
  (7, 2, '2 Kings 1-4', '["2 Kings 1","2 Kings 2","2 Kings 3","2 Kings 4"]'::jsonb),
  (7, 3, '2 Kings 5-8', '["2 Kings 5","2 Kings 6","2 Kings 7","2 Kings 8"]'::jsonb),
  (7, 4, '2 Kings 9-11', '["2 Kings 9","2 Kings 10","2 Kings 11"]'::jsonb),
  (7, 5, '2 Kings 12-13; 2 Chronicles 24', '["2 Kings 12","2 Kings 13","2 Chronicles 24"]'::jsonb),
  (7, 6, '2 Kings 14; 2 Chronicles 25', '["2 Kings 14","2 Chronicles 25"]'::jsonb),
  (7, 7, 'Jonah 1-4', '["Jonah 1","Jonah 2","Jonah 3","Jonah 4"]'::jsonb),
  (7, 8, '2 Kings 15; 2 Chronicles 26', '["2 Kings 15","2 Chronicles 26"]'::jsonb),
  (7, 9, 'Isaiah 1-4', '["Isaiah 1","Isaiah 2","Isaiah 3","Isaiah 4"]'::jsonb),
  (7, 10, 'Isaiah 5-8', '["Isaiah 5","Isaiah 6","Isaiah 7","Isaiah 8"]'::jsonb),
  (7, 11, 'Amos 1-5', '["Amos 1","Amos 2","Amos 3","Amos 4","Amos 5"]'::jsonb),
  (7, 12, 'Amos 6-9', '["Amos 6","Amos 7","Amos 8","Amos 9"]'::jsonb),
  (7, 13, '2 Chronicles 27; Isaiah 9-12', '["2 Chronicles 27","Isaiah 9","Isaiah 10","Isaiah 11","Isaiah 12"]'::jsonb),
  (7, 14, 'Micah 1-7', '["Micah 1","Micah 2","Micah 3","Micah 4","Micah 5","Micah 6","Micah 7"]'::jsonb),
  (7, 15, '2 Chronicles 28; 2 Kings 16-17', '["2 Chronicles 28","2 Kings 16","2 Kings 17"]'::jsonb),
  (7, 16, 'Isaiah 13-17', '["Isaiah 13","Isaiah 14","Isaiah 15","Isaiah 16","Isaiah 17"]'::jsonb),
  (7, 17, 'Isaiah 18-22', '["Isaiah 18","Isaiah 19","Isaiah 20","Isaiah 21","Isaiah 22"]'::jsonb),
  (7, 18, 'Isaiah 23-27', '["Isaiah 23","Isaiah 24","Isaiah 25","Isaiah 26","Isaiah 27"]'::jsonb),
  (7, 19, '2 Kings 18:1-8; 2 Chronicles 29-31; Psalm 48', '["2 Kings 18:1-8","2 Chronicles 29","2 Chronicles 30","2 Chronicles 31","Psalm 48"]'::jsonb),
  (7, 20, 'Hosea 1-7', '["Hosea 1","Hosea 2","Hosea 3","Hosea 4","Hosea 5","Hosea 6","Hosea 7"]'::jsonb),
  (7, 21, 'Hosea 8-14', '["Hosea 8","Hosea 9","Hosea 10","Hosea 11","Hosea 12","Hosea 13","Hosea 14"]'::jsonb),
  (7, 22, 'Isaiah 28-30', '["Isaiah 28","Isaiah 29","Isaiah 30"]'::jsonb),
  (7, 23, 'Isaiah 31-34', '["Isaiah 31","Isaiah 32","Isaiah 33","Isaiah 34"]'::jsonb),
  (7, 24, 'Isaiah 35-36', '["Isaiah 35","Isaiah 36"]'::jsonb),
  (7, 25, 'Isaiah 37-39; Psalm 76', '["Isaiah 37","Isaiah 38","Isaiah 39","Psalm 76"]'::jsonb),
  (7, 26, 'Isaiah 40-43', '["Isaiah 40","Isaiah 41","Isaiah 42","Isaiah 43"]'::jsonb),
  (7, 27, 'Isaiah 44-48', '["Isaiah 44","Isaiah 45","Isaiah 46","Isaiah 47","Isaiah 48"]'::jsonb),
  (7, 28, '2 Kings 18:9-37; 2 Kings 19:1-37; Psalm 46, 80, 135', '["2 Kings 18:9-37","2 Kings 19:1-37","Psalm 46","Psalm 80","Psalm 135"]'::jsonb),
  (7, 29, 'Isaiah 49-53', '["Isaiah 49","Isaiah 50","Isaiah 51","Isaiah 52","Isaiah 53"]'::jsonb),
  (7, 30, 'Isaiah 54-58', '["Isaiah 54","Isaiah 55","Isaiah 56","Isaiah 57","Isaiah 58"]'::jsonb),
  (7, 31, 'Isaiah 59-63', '["Isaiah 59","Isaiah 60","Isaiah 61","Isaiah 62","Isaiah 63"]'::jsonb),
  (8, 1, 'Isaiah 64-66', '["Isaiah 64","Isaiah 65","Isaiah 66"]'::jsonb),
  (8, 2, '2 Kings 20-21', '["2 Kings 20","2 Kings 21"]'::jsonb),
  (8, 3, '2 Chronicles 32-33', '["2 Chronicles 32","2 Chronicles 33"]'::jsonb),
  (8, 4, 'Nahum 1-3', '["Nahum 1","Nahum 2","Nahum 3"]'::jsonb),
  (8, 5, '2 Kings 22-23; 2 Chronicles 34-35', '["2 Kings 22","2 Kings 23","2 Chronicles 34","2 Chronicles 35"]'::jsonb),
  (8, 6, 'Zephaniah 1-3', '["Zephaniah 1","Zephaniah 2","Zephaniah 3"]'::jsonb),
  (8, 7, 'Jeremiah 1-3', '["Jeremiah 1","Jeremiah 2","Jeremiah 3"]'::jsonb),
  (8, 8, 'Jeremiah 4-6', '["Jeremiah 4","Jeremiah 5","Jeremiah 6"]'::jsonb),
  (8, 9, 'Jeremiah 7-9', '["Jeremiah 7","Jeremiah 8","Jeremiah 9"]'::jsonb),
  (8, 10, 'Jeremiah 10-13', '["Jeremiah 10","Jeremiah 11","Jeremiah 12","Jeremiah 13"]'::jsonb),
  (8, 11, 'Jeremiah 14-17', '["Jeremiah 14","Jeremiah 15","Jeremiah 16","Jeremiah 17"]'::jsonb),
  (8, 12, 'Jeremiah 18-22', '["Jeremiah 18","Jeremiah 19","Jeremiah 20","Jeremiah 21","Jeremiah 22"]'::jsonb),
  (8, 13, 'Jeremiah 23-25', '["Jeremiah 23","Jeremiah 24","Jeremiah 25"]'::jsonb),
  (8, 14, 'Jeremiah 26-29', '["Jeremiah 26","Jeremiah 27","Jeremiah 28","Jeremiah 29"]'::jsonb),
  (8, 15, 'Jeremiah 30-31', '["Jeremiah 30","Jeremiah 31"]'::jsonb),
  (8, 16, 'Jeremiah 32-34', '["Jeremiah 32","Jeremiah 33","Jeremiah 34"]'::jsonb),
  (8, 17, 'Jeremiah 35-37', '["Jeremiah 35","Jeremiah 36","Jeremiah 37"]'::jsonb),
  (8, 18, 'Jeremiah 38-40; Psalm 74, 79', '["Jeremiah 38","Jeremiah 39","Jeremiah 40","Psalm 74","Psalm 79"]'::jsonb),
  (8, 19, '2 Kings 24-25; 2 Chronicles 36', '["2 Kings 24","2 Kings 25","2 Chronicles 36"]'::jsonb),
  (8, 20, 'Habakkuk 1-3', '["Habakkuk 1","Habakkuk 2","Habakkuk 3"]'::jsonb),
  (8, 21, 'Jeremiah 41-45', '["Jeremiah 41","Jeremiah 42","Jeremiah 43","Jeremiah 44","Jeremiah 45"]'::jsonb),
  (8, 22, 'Jeremiah 46-48', '["Jeremiah 46","Jeremiah 47","Jeremiah 48"]'::jsonb),
  (8, 23, 'Jeremiah 49-50', '["Jeremiah 49","Jeremiah 50"]'::jsonb),
  (8, 24, 'Jeremiah 51-52', '["Jeremiah 51","Jeremiah 52"]'::jsonb),
  (8, 25, 'Lamentations 1; Lamentations 2; Lamentations 3:1-36', '["Lamentations 1","Lamentations 2","Lamentations 3:1-36"]'::jsonb),
  (8, 26, 'Lamentations 3:37-66; Lamentations 4; Lamentations 5:1-22', '["Lamentations 3:37-66","Lamentations 4","Lamentations 5:1-22"]'::jsonb),
  (8, 27, 'Ezekiel 1-4', '["Ezekiel 1","Ezekiel 2","Ezekiel 3","Ezekiel 4"]'::jsonb),
  (8, 28, 'Ezekiel 5-8', '["Ezekiel 5","Ezekiel 6","Ezekiel 7","Ezekiel 8"]'::jsonb),
  (8, 29, 'Ezekiel 9-12', '["Ezekiel 9","Ezekiel 10","Ezekiel 11","Ezekiel 12"]'::jsonb),
  (8, 30, 'Ezekiel 13-15', '["Ezekiel 13","Ezekiel 14","Ezekiel 15"]'::jsonb),
  (8, 31, 'Ezekiel 16-17', '["Ezekiel 16","Ezekiel 17"]'::jsonb),
  (9, 1, 'Ezekiel 18-19', '["Ezekiel 18","Ezekiel 19"]'::jsonb),
  (9, 2, 'Ezekiel 20-21', '["Ezekiel 20","Ezekiel 21"]'::jsonb),
  (9, 3, 'Ezekiel 22-23', '["Ezekiel 22","Ezekiel 23"]'::jsonb),
  (9, 4, 'Ezekiel 24-27', '["Ezekiel 24","Ezekiel 25","Ezekiel 26","Ezekiel 27"]'::jsonb),
  (9, 5, 'Ezekiel 28-31', '["Ezekiel 28","Ezekiel 29","Ezekiel 30","Ezekiel 31"]'::jsonb),
  (9, 6, 'Ezekiel 32-34', '["Ezekiel 32","Ezekiel 33","Ezekiel 34"]'::jsonb),
  (9, 7, 'Ezekiel 35-37', '["Ezekiel 35","Ezekiel 36","Ezekiel 37"]'::jsonb),
  (9, 8, 'Ezekiel 38-39', '["Ezekiel 38","Ezekiel 39"]'::jsonb),
  (9, 9, 'Ezekiel 40-41', '["Ezekiel 40","Ezekiel 41"]'::jsonb),
  (9, 10, 'Ezekiel 42-43', '["Ezekiel 42","Ezekiel 43"]'::jsonb),
  (9, 11, 'Ezekiel 44-45', '["Ezekiel 44","Ezekiel 45"]'::jsonb),
  (9, 12, 'Ezekiel 46-48', '["Ezekiel 46","Ezekiel 47","Ezekiel 48"]'::jsonb),
  (9, 13, 'Joel 1-3', '["Joel 1","Joel 2","Joel 3"]'::jsonb),
  (9, 14, 'Daniel 1-3', '["Daniel 1","Daniel 2","Daniel 3"]'::jsonb),
  (9, 15, 'Daniel 4-6', '["Daniel 4","Daniel 5","Daniel 6"]'::jsonb),
  (9, 16, 'Daniel 7-9', '["Daniel 7","Daniel 8","Daniel 9"]'::jsonb),
  (9, 17, 'Daniel 10-12', '["Daniel 10","Daniel 11","Daniel 12"]'::jsonb),
  (9, 18, 'Ezra 1-3', '["Ezra 1","Ezra 2","Ezra 3"]'::jsonb),
  (9, 19, 'Ezra 4-6; Psalm 137', '["Ezra 4","Ezra 5","Ezra 6","Psalm 137"]'::jsonb),
  (9, 20, 'Haggai 1-2', '["Haggai 1","Haggai 2"]'::jsonb),
  (9, 21, 'Zechariah 1-7', '["Zechariah 1","Zechariah 2","Zechariah 3","Zechariah 4","Zechariah 5","Zechariah 6","Zechariah 7"]'::jsonb),
  (9, 22, 'Zechariah 8-14', '["Zechariah 8","Zechariah 9","Zechariah 10","Zechariah 11","Zechariah 12","Zechariah 13","Zechariah 14"]'::jsonb),
  (9, 23, 'Esther 1-5', '["Esther 1","Esther 2","Esther 3","Esther 4","Esther 5"]'::jsonb),
  (9, 24, 'Esther 6-10', '["Esther 6","Esther 7","Esther 8","Esther 9","Esther 10"]'::jsonb),
  (9, 25, 'Ezra 7-10', '["Ezra 7","Ezra 8","Ezra 9","Ezra 10"]'::jsonb),
  (9, 26, 'Nehemiah 1-5', '["Nehemiah 1","Nehemiah 2","Nehemiah 3","Nehemiah 4","Nehemiah 5"]'::jsonb),
  (9, 27, 'Nehemiah 6-7', '["Nehemiah 6","Nehemiah 7"]'::jsonb),
  (9, 28, 'Nehemiah 8-10', '["Nehemiah 8","Nehemiah 9","Nehemiah 10"]'::jsonb),
  (9, 29, 'Nehemiah 11-13; Psalm 126', '["Nehemiah 11","Nehemiah 12","Nehemiah 13","Psalm 126"]'::jsonb),
  (9, 30, 'Malachi 1-4', '["Malachi 1","Malachi 2","Malachi 3","Malachi 4"]'::jsonb),
  (10, 1, 'Luke 1; John 1:1-14', '["Luke 1","John 1:1-14"]'::jsonb),
  (10, 2, 'Matthew 1; Luke 2:1-38', '["Matthew 1","Luke 2:1-38"]'::jsonb),
  (10, 3, 'Matthew 2; Luke 2:39-52', '["Matthew 2","Luke 2:39-52"]'::jsonb),
  (10, 4, 'Matthew 3; Mark 1; Luke 3', '["Matthew 3","Mark 1","Luke 3"]'::jsonb),
  (10, 5, 'Matthew 4; Luke 4-5; John 1:15-51', '["Matthew 4","Luke 4","Luke 5","John 1:15-51"]'::jsonb),
  (10, 6, 'John 2-4', '["John 2","John 3","John 4"]'::jsonb),
  (10, 7, 'Mark 2', '["Mark 2"]'::jsonb),
  (10, 8, 'John 5', '["John 5"]'::jsonb),
  (10, 9, 'Matthew 12:1-21; Mark 3; Luke 6', '["Matthew 12:1-21","Mark 3","Luke 6"]'::jsonb),
  (10, 10, 'Matthew 5-7', '["Matthew 5","Matthew 6","Matthew 7"]'::jsonb),
  (10, 11, 'Matthew 8:1-13; Luke 7', '["Matthew 8:1-13","Luke 7"]'::jsonb),
  (10, 12, 'Matthew 11', '["Matthew 11"]'::jsonb),
  (10, 13, 'Matthew 12:22-50; Luke 11', '["Matthew 12:22-50","Luke 11"]'::jsonb),
  (10, 14, 'Matthew 13; Luke 8', '["Matthew 13","Luke 8"]'::jsonb),
  (10, 15, 'Matthew 8:14-34; Mark 4-5', '["Matthew 8:14-34","Mark 4","Mark 5"]'::jsonb),
  (10, 16, 'Matthew 9-10', '["Matthew 9","Matthew 10"]'::jsonb),
  (10, 17, 'Matthew 14; Mark 6; Luke 9:1-17', '["Matthew 14","Mark 6","Luke 9:1-17"]'::jsonb),
  (10, 18, 'John 6', '["John 6"]'::jsonb),
  (10, 19, 'Matthew 15; Mark 7', '["Matthew 15","Mark 7"]'::jsonb),
  (10, 20, 'Matthew 16; Mark 8; Luke 9:18-27', '["Matthew 16","Mark 8","Luke 9:18-27"]'::jsonb),
  (10, 21, 'Matthew 17; Mark 9; Luke 9:28-62', '["Matthew 17","Mark 9","Luke 9:28-62"]'::jsonb),
  (10, 22, 'Matthew 18', '["Matthew 18"]'::jsonb),
  (10, 23, 'John 7-8', '["John 7","John 8"]'::jsonb),
  (10, 24, 'John 9:1-41; John 10:1-21', '["John 9:1-41","John 10:1-21"]'::jsonb),
  (10, 25, 'Luke 10-11; John 10:22-42', '["Luke 10","Luke 11","John 10:22-42"]'::jsonb),
  (10, 26, 'Luke 12-13', '["Luke 12","Luke 13"]'::jsonb),
  (10, 27, 'Luke 14-15', '["Luke 14","Luke 15"]'::jsonb),
  (10, 28, 'Luke 16; Luke 17:1-10', '["Luke 16","Luke 17:1-10"]'::jsonb),
  (10, 29, 'John 11', '["John 11"]'::jsonb),
  (10, 30, 'Luke 17:11-37; Luke 18:1-14', '["Luke 17:11-37","Luke 18:1-14"]'::jsonb),
  (10, 31, 'Matthew 19; Mark 10', '["Matthew 19","Mark 10"]'::jsonb),
  (11, 1, 'Matthew 20-21', '["Matthew 20","Matthew 21"]'::jsonb),
  (11, 2, 'Luke 18:15-43; Luke 19:1-48', '["Luke 18:15-43","Luke 19:1-48"]'::jsonb),
  (11, 3, 'Mark 11; John 12', '["Mark 11","John 12"]'::jsonb),
  (11, 4, 'Matthew 22; Mark 12', '["Matthew 22","Mark 12"]'::jsonb),
  (11, 5, 'Matthew 23; Luke 20-21', '["Matthew 23","Luke 20","Luke 21"]'::jsonb),
  (11, 6, 'Mark 13', '["Mark 13"]'::jsonb),
  (11, 7, 'Matthew 24', '["Matthew 24"]'::jsonb),
  (11, 8, 'Matthew 25', '["Matthew 25"]'::jsonb),
  (11, 9, 'Matthew 26; Mark 14', '["Matthew 26","Mark 14"]'::jsonb),
  (11, 10, 'Luke 22; John 13', '["Luke 22","John 13"]'::jsonb),
  (11, 11, 'John 14-17', '["John 14","John 15","John 16","John 17"]'::jsonb),
  (11, 12, 'Matthew 27; Mark 15', '["Matthew 27","Mark 15"]'::jsonb),
  (11, 13, 'Luke 23; John 18-19', '["Luke 23","John 18","John 19"]'::jsonb),
  (11, 14, 'Matthew 28; Mark 16', '["Matthew 28","Mark 16"]'::jsonb),
  (11, 15, 'Luke 24; John 20-21', '["Luke 24","John 20","John 21"]'::jsonb),
  (11, 16, 'Acts 1-3', '["Acts 1","Acts 2","Acts 3"]'::jsonb),
  (11, 17, 'Acts 4-6', '["Acts 4","Acts 5","Acts 6"]'::jsonb),
  (11, 18, 'Acts 7-8', '["Acts 7","Acts 8"]'::jsonb),
  (11, 19, 'Acts 9-10', '["Acts 9","Acts 10"]'::jsonb),
  (11, 20, 'Acts 11-12', '["Acts 11","Acts 12"]'::jsonb),
  (11, 21, 'Acts 13-14', '["Acts 13","Acts 14"]'::jsonb),
  (11, 22, 'James 1-5', '["James 1","James 2","James 3","James 4","James 5"]'::jsonb),
  (11, 23, 'Acts 15-16', '["Acts 15","Acts 16"]'::jsonb),
  (11, 24, 'Galatians 1-3', '["Galatians 1","Galatians 2","Galatians 3"]'::jsonb),
  (11, 25, 'Galatians 4-6', '["Galatians 4","Galatians 5","Galatians 6"]'::jsonb),
  (11, 26, 'Acts 17; Acts 18:1-18', '["Acts 17","Acts 18:1-18"]'::jsonb),
  (11, 27, '1 Thessalonians 1-5; 2 Thessalonians 1-3', '["1 Thessalonians 1","1 Thessalonians 2","1 Thessalonians 3","1 Thessalonians 4","1 Thessalonians 5","2 Thessalonians 1","2 Thessalonians 2","2 Thessalonians 3"]'::jsonb),
  (11, 28, 'Acts 18:19-28; Acts 19:1-41', '["Acts 18:19-28","Acts 19:1-41"]'::jsonb),
  (11, 29, '1 Corinthians 1-4', '["1 Corinthians 1","1 Corinthians 2","1 Corinthians 3","1 Corinthians 4"]'::jsonb),
  (11, 30, '1 Corinthians 5-8', '["1 Corinthians 5","1 Corinthians 6","1 Corinthians 7","1 Corinthians 8"]'::jsonb),
  (12, 1, '1 Corinthians 9-11', '["1 Corinthians 9","1 Corinthians 10","1 Corinthians 11"]'::jsonb),
  (12, 2, '1 Corinthians 12-14', '["1 Corinthians 12","1 Corinthians 13","1 Corinthians 14"]'::jsonb),
  (12, 3, '1 Corinthians 15-16', '["1 Corinthians 15","1 Corinthians 16"]'::jsonb),
  (12, 4, '2 Corinthians 1-4', '["2 Corinthians 1","2 Corinthians 2","2 Corinthians 3","2 Corinthians 4"]'::jsonb),
  (12, 5, '2 Corinthians 5-9', '["2 Corinthians 5","2 Corinthians 6","2 Corinthians 7","2 Corinthians 8","2 Corinthians 9"]'::jsonb),
  (12, 6, '2 Corinthians 10-13', '["2 Corinthians 10","2 Corinthians 11","2 Corinthians 12","2 Corinthians 13"]'::jsonb),
  (12, 7, 'Acts 20:1-3; Romans 1-3', '["Acts 20:1-3","Romans 1","Romans 2","Romans 3"]'::jsonb),
  (12, 8, 'Romans 4-7', '["Romans 4","Romans 5","Romans 6","Romans 7"]'::jsonb),
  (12, 9, 'Romans 8-10', '["Romans 8","Romans 9","Romans 10"]'::jsonb),
  (12, 10, 'Romans 11-13', '["Romans 11","Romans 12","Romans 13"]'::jsonb),
  (12, 11, 'Romans 14-16', '["Romans 14","Romans 15","Romans 16"]'::jsonb),
  (12, 12, 'Acts 20:4-38; Acts 21; Acts 22; Acts 23:1-35', '["Acts 20:4-38","Acts 21","Acts 22","Acts 23:1-35"]'::jsonb),
  (12, 13, 'Acts 24-26', '["Acts 24","Acts 25","Acts 26"]'::jsonb),
  (12, 14, 'Acts 27-28', '["Acts 27","Acts 28"]'::jsonb),
  (12, 15, 'Colossians 1-4; Philemon', '["Colossians 1","Colossians 2","Colossians 3","Colossians 4","Philemon 1"]'::jsonb),
  (12, 16, 'Ephesians 1-6', '["Ephesians 1","Ephesians 2","Ephesians 3","Ephesians 4","Ephesians 5","Ephesians 6"]'::jsonb),
  (12, 17, 'Philippians 1-4', '["Philippians 1","Philippians 2","Philippians 3","Philippians 4"]'::jsonb),
  (12, 18, '1 Timothy 1-6', '["1 Timothy 1","1 Timothy 2","1 Timothy 3","1 Timothy 4","1 Timothy 5","1 Timothy 6"]'::jsonb),
  (12, 19, 'Titus 1-3', '["Titus 1","Titus 2","Titus 3"]'::jsonb),
  (12, 20, '1 Peter 1-5', '["1 Peter 1","1 Peter 2","1 Peter 3","1 Peter 4","1 Peter 5"]'::jsonb),
  (12, 21, 'Hebrews 1-6', '["Hebrews 1","Hebrews 2","Hebrews 3","Hebrews 4","Hebrews 5","Hebrews 6"]'::jsonb),
  (12, 22, 'Hebrews 7-10', '["Hebrews 7","Hebrews 8","Hebrews 9","Hebrews 10"]'::jsonb),
  (12, 23, 'Hebrews 11-13', '["Hebrews 11","Hebrews 12","Hebrews 13"]'::jsonb),
  (12, 24, '2 Timothy 1-4', '["2 Timothy 1","2 Timothy 2","2 Timothy 3","2 Timothy 4"]'::jsonb),
  (12, 25, '2 Peter 1-3; Jude', '["2 Peter 1","2 Peter 2","2 Peter 3","Jude 1"]'::jsonb),
  (12, 26, '1 John 1-5', '["1 John 1","1 John 2","1 John 3","1 John 4","1 John 5"]'::jsonb),
  (12, 27, '2 John; 3 John', '["2 John 1","3 John 1"]'::jsonb),
  (12, 28, 'Revelation 1-5', '["Revelation 1","Revelation 2","Revelation 3","Revelation 4","Revelation 5"]'::jsonb),
  (12, 29, 'Revelation 6-11', '["Revelation 6","Revelation 7","Revelation 8","Revelation 9","Revelation 10","Revelation 11"]'::jsonb),
  (12, 30, 'Revelation 12-18', '["Revelation 12","Revelation 13","Revelation 14","Revelation 15","Revelation 16","Revelation 17","Revelation 18"]'::jsonb),
  (12, 31, 'Revelation 19-22', '["Revelation 19","Revelation 20","Revelation 21","Revelation 22"]'::jsonb);

create table public.member_bible_plan_reads (
  member_id uuid not null references auth.users (id) on delete cascade,
  plan_year integer not null check (plan_year between 2020 and 2100),
  month smallint not null,
  day smallint not null,
  passage_reference text not null,
  read_at timestamptz not null default now(),
  primary key (member_id, plan_year, month, day, passage_reference),
  foreign key (month, day) references public.bible_plan_schedule (month, day)
);

create index member_bible_plan_reads_member_date_idx
  on public.member_bible_plan_reads (member_id, plan_year, month, day);
alter table public.member_bible_plan_reads enable row level security;
create policy member_bible_plan_reads_owner_select
  on public.member_bible_plan_reads for select to authenticated
  using ((select auth.uid()) = member_id);
revoke all on public.member_bible_plan_reads from public, anon, authenticated;
grant select on public.member_bible_plan_reads to authenticated;

-- Only the scheduled Manila day may be marked. The caller cannot choose a
-- different member, backdate a read, or submit a reference outside the plan.
create function public.mark_my_bible_plan_passage_read(
  p_plan_date date,
  p_reference text
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_member_id uuid := auth.uid();
  v_now timestamptz := clock_timestamp();
  v_today date := (v_now at time zone 'Asia/Manila')::date;
  v_passages jsonb;
  v_read_count integer;
  v_total integer;
begin
  if v_member_id is null then
    raise exception 'Authentication is required';
  end if;
  if p_plan_date is null or p_plan_date <> v_today then
    raise exception 'Only today''s assigned reading may be marked';
  end if;
  if p_reference is null or btrim(p_reference) = '' then
    raise exception 'A passage reference is required';
  end if;

  select schedule.passages into v_passages
  from public.bible_plan_schedule as schedule
  where schedule.month = extract(month from p_plan_date)::smallint
    and schedule.day = extract(day from p_plan_date)::smallint;
  if v_passages is null or not (v_passages ? p_reference) then
    raise exception 'This passage is not assigned today';
  end if;

  insert into public.member_bible_plan_reads (
    member_id, plan_year, month, day, passage_reference, read_at
  ) values (
    v_member_id,
    extract(year from p_plan_date)::integer,
    extract(month from p_plan_date)::smallint,
    extract(day from p_plan_date)::smallint,
    p_reference,
    v_now
  ) on conflict do nothing;

  select count(*) into v_read_count
  from public.member_bible_plan_reads as reads
  where reads.member_id = v_member_id
    and reads.plan_year = extract(year from p_plan_date)::integer
    and reads.month = extract(month from p_plan_date)::smallint
    and reads.day = extract(day from p_plan_date)::smallint;
  v_total := jsonb_array_length(v_passages);

  return jsonb_build_object(
    'plan_date', p_plan_date,
    'read_count', v_read_count,
    'total_count', v_total,
    'day_complete', v_read_count = v_total
  );
end;
$$;

revoke all on function public.mark_my_bible_plan_passage_read(date, text)
  from public, anon;
grant execute on function public.mark_my_bible_plan_passage_read(date, text)
  to authenticated;

-- One member-private response supplies the month checklist and current streak.
create function public.get_my_bible_plan_month(p_month date)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_member_id uuid := auth.uid();
  v_today date := (now() at time zone 'Asia/Manila')::date;
  v_start date;
  v_end date;
  v_cursor date;
  v_streak integer := 0;
  v_complete boolean;
  v_days jsonb;
begin
  if v_member_id is null then
    raise exception 'Authentication is required';
  end if;
  if p_month is null then
    raise exception 'A month is required';
  end if;
  v_start := date_trunc('month', p_month)::date;
  v_end := (v_start + interval '1 month - 1 day')::date;

  select coalesce(jsonb_agg(jsonb_build_object(
    'date', dates.plan_date::date,
    'source_reading', schedule.source_reading,
    'passages', schedule.passages,
    'read_references', coalesce((
      select jsonb_agg(reads.passage_reference order by reads.passage_reference)
      from public.member_bible_plan_reads as reads
      where reads.member_id = v_member_id
        and reads.plan_year = extract(year from dates.plan_date)::integer
        and reads.month = extract(month from dates.plan_date)::smallint
        and reads.day = extract(day from dates.plan_date)::smallint
    ), '[]'::jsonb)
  ) order by dates.plan_date), '[]'::jsonb)
  into v_days
  from generate_series(
    v_start::timestamp, v_end::timestamp, interval '1 day'
  ) as dates(plan_date)
  left join public.bible_plan_schedule as schedule
    on schedule.month = extract(month from dates.plan_date)::smallint
   and schedule.day = extract(day from dates.plan_date)::smallint;

  v_cursor := v_today;
  -- An incomplete current day does not erase the streak earned yesterday.
  select exists (
    select 1 from public.bible_plan_schedule as schedule
    where schedule.month = extract(month from v_cursor)::smallint
      and schedule.day = extract(day from v_cursor)::smallint
      and jsonb_array_length(schedule.passages) = (
        select count(*) from public.member_bible_plan_reads as reads
        where reads.member_id = v_member_id
          and reads.plan_year = extract(year from v_cursor)::integer
          and reads.month = extract(month from v_cursor)::smallint
          and reads.day = extract(day from v_cursor)::smallint
      )
  ) into v_complete;
  if not v_complete then
    v_cursor := v_cursor - 1;
  end if;

  while v_cursor >= date '2020-01-01' loop
    -- The source schedule has no February 29 assignment; it is neutral.
    if extract(month from v_cursor) = 2 and
       extract(day from v_cursor) = 29 then
      v_cursor := v_cursor - 1;
      continue;
    end if;
    select exists (
      select 1 from public.bible_plan_schedule as schedule
      where schedule.month = extract(month from v_cursor)::smallint
        and schedule.day = extract(day from v_cursor)::smallint
        and jsonb_array_length(schedule.passages) = (
          select count(*) from public.member_bible_plan_reads as reads
          where reads.member_id = v_member_id
            and reads.plan_year = extract(year from v_cursor)::integer
            and reads.month = extract(month from v_cursor)::smallint
            and reads.day = extract(day from v_cursor)::smallint
            and (reads.read_at at time zone 'Asia/Manila')::date = v_cursor
        )
    ) into v_complete;
    if not v_complete then exit; end if;
    v_streak := v_streak + 1;
    v_cursor := v_cursor - 1;
  end loop;

  return jsonb_build_object(
    'month', v_start,
    'today', v_today,
    'days', v_days,
    'current_streak', v_streak
  );
end;
$$;

revoke all on function public.get_my_bible_plan_month(date)
  from public, anon;
grant execute on function public.get_my_bible_plan_month(date)
  to authenticated;

commit;
