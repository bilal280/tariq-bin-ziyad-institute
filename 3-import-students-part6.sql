-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 6 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 251. ظ…ط­ظ…ظˆط¯ ظپظ„ط§ط­ط© 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ظپظ„ط§ط­ط© ',
  id,
  'طھظ„ط§ظˆط©',
  'ط؛ظٹط± ظ…ط­ط¯ط¯',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 252. ط¹ط¨ط¯ ط§ظ„ط­ظƒظٹظ… ط³ظ„ط®ظˆ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ط­ظƒظٹظ… ط³ظ„ط®ظˆ ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¨ط­ط§ط¬ط© طھط­ط¯ظٹط¯ ظ…ط³طھظˆظ‰ ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 253. ظˆظ„ظٹط¯ ط¹ط¨ط¯ ط§ظ„ظ„ظ‡
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆظ„ظٹط¯ ط¹ط¨ط¯ ط§ظ„ظ„ظ‡',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯ ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 254. ظƒط§ظ…ظ„ طھط±ظٹط³ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظƒط§ظ…ظ„ طھط±ظٹط³ظٹ ',
  id,
  'طھظ„ط§ظˆط©',
  NULL,
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 255. ظ…ط­ظ…ط¯ ط¬ط¨ط¬ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¬ط¨ط¬ظٹ ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 256. ط¨ط´ط± ط¬ط¨ط¬ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ط´ط± ط¬ط¨ط¬ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ… ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 257. ظ†ظˆط± ط§ظ„ط¯ظٹظ† ظ…ط±ط§ط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ†ظˆط± ط§ظ„ط¯ظٹظ† ظ…ط±ط§ط¯',
  id,
  'طھظ„ط§ظˆط©',
  'طھط£ط³ظٹط³',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 258. ظ…ظ„ط§ط­ط¸ط© ظ†ظ‚ظ„ ط­ط³ط§ظ† ظ†ط­ط§ط³ ظ…ظ† ط§ط³طھط§ط° ظپظˆط²ظٹ ط§ظ„ظ‰ ط§ظ…ظٹظ† ط§ط·ط±ط´ ط§ظ† ط§ظ…ظƒظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ظ„ط§ط­ط¸ط© ظ†ظ‚ظ„ ط­ط³ط§ظ† ظ†ط­ط§ط³ ظ…ظ† ط§ط³طھط§ط° ظپظˆط²ظٹ ط§ظ„ظ‰ ط§ظ…ظٹظ† ط§ط·ط±ط´ ط§ظ† ط§ظ…ظƒظ†',
  id,
  'طھظ„ط§ظˆط©',
  NULL,
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 259. ط­ط³ظ† ط¬ط§ظ†ط§طھ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ظ† ط¬ط§ظ†ط§طھ',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 260. ط²ظٹظ† ط؛ط²ط§ظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹظ† ط؛ط²ط§ظ„',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 261. ط¹ط¨ط¯ط§ظ„ظ…ط¬ظٹط¯ ظ‚ط¯ظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ…ط¬ظٹط¯ ظ‚ط¯ظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 262. ط¥ط¨ط±ط§ظ‡ظٹظ… ظپط­ط§ظ…
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… ظپط­ط§ظ…',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 263. ط§ط­ظ…ط¯ ط§ظ„ط¹ظ„ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط§ظ„ط¹ظ„ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '8',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 264. ط§ظ…ظٹط± ط´ط¹ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ…ظٹط± ط´ط¹ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظ„طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 265. ظ„ظٹط« ظ…ط­ظ…ظˆط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ„ظٹط« ظ…ط­ظ…ظˆط¯',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 266. ظ…ط­ظ…ط¯ ظ…ط¯ظ‡ظˆط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ…ط¯ظ‡ظˆط´',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 267. ط§ط¯ظ… ظ…ط±ظƒظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¯ظ… ظ…ط±ظƒظ†',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 268. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ظ…ط¯ظ‡ظˆط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ظ…ط¯ظ‡ظˆط´',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 269. ط±ظˆط§ط¯ ط®ط¨ط§ط²ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط±ظˆط§ط¯ ط®ط¨ط§ط²ط©',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 270. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط¯ط¨ط§ط³
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط¯ط¨ط§ط³',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 271. ط¹ط¨ط¯ط§ظ„ظƒط±ظٹظ… ط·ط¨ط§ط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظƒط±ظٹظ… ط·ط¨ط§ط´',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 272. ظ…ط­ظ…ط¯ ط¬ظ„ظٹظ„ط§طھظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¬ظ„ظٹظ„ط§طھظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 273. ط؛ظٹط« ط¨ط§ط±ظˆط¯ط¬ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط؛ظٹط« ط¨ط§ط±ظˆط¯ط¬ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '6',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 274. ظ…ط­ظ…ط¯ ط¨ظٹط±ظ‚ط¯ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¨ظٹط±ظ‚ط¯ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 275. ط§ط­ظ…ط¯ ط§ط¯ظٹط¨ ط§ظ„ط¹ظ„ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط§ط¯ظٹط¨ ط§ظ„ط¹ظ„ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© ط§ظ„ط¹ط´ط±ظٹظ†',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 276. ط­ظ…ظٹط¯ ط­ط³ظˆ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ظ…ظٹط¯ ط­ط³ظˆ ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 277. ظ…ط­ظ…ط¯ ط§ظ…ظٹظ† ط¨ط³ط§ط·ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط§ظ…ظٹظ† ط¨ط³ط§ط·ط©',
  id,
  'طھظ„ط§ظˆط©',
  'ط«ط§ظ„ط« ط®ظ…ط³ط© ',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 278. ط§ظ„ظ…طھط³ظٹط¨ظٹظ† ظ…ط³ط§ط، 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ„ظ…طھط³ظٹط¨ظٹظ† ظ…ط³ط§ط، ',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظ„ظ…ط³طھظˆظ‰',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- 279. ظˆط³ظٹظ… ظƒط¨ظ‡
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆط³ظٹظ… ظƒط¨ظ‡',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  NULL
FROM circles 
WHERE name = 'ط§ظ„ظ…ظ†ظ‚ط·ط¹ظٹظ†';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
