-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 5 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 201. ط­ط¨ظٹط¨ ظ†ظ‚ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط¨ظٹط¨ ظ†ظ‚ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  '15',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 202. ظٹظˆط³ظپ ط§ظ„ظ‡ظٹط¨
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ط§ظ„ظ‡ظٹط¨',
  id,
  'طھظ„ط§ظˆط©',
  '12',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 203. ط¬ظ…ط§ظ„ ظ…طµط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ظ…ط§ظ„ ظ…طµط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '25',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 204. ظ…ط¬ط¯ ط±ظ†ط§ط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط¬ط¯ ط±ظ†ط§ط´',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 205. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظˆط³ط·ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظˆط³ط·ط©',
  id,
  'طھظ„ط§ظˆط©',
  '17',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 206. ظ…ط­ظ…ط¯ ط¹ظˆظٹط¬ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¹ظˆظٹط¬ط©',
  id,
  'طھظ„ط§ظˆط©',
  '17',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 207. ظ…ط­ظ…ط¯ ط¯ط§ظ„ط§طھظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¯ط§ظ„ط§طھظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 208. ظ…ط­ظ…ط¯ ط®ط´ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط®ط´ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '17',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 209. ط¹ظ…ط± ط±ظ‚ظٹط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط±ظ‚ظٹط©',
  id,
  'طھظ„ط§ظˆط©',
  '22',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 210. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظ…ط¨ظٹط¶
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظ…ط¨ظٹط¶',
  id,
  'طھظ„ط§ظˆط©',
  '12',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 211. ظ…ط­ظ…ط¯ ظ…طµط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ…طµط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '19',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 212. ظ…طµط·ظپظ‰ ط¹ظ‚ظٹظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ط¹ظ‚ظٹظ„',
  id,
  'طھظ„ط§ظˆط©',
  'ط«ط§ظ„ط« ط®ظ…ط³ط© ',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 213. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط§ظ„ط¹ظ…ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط§ظ„ط¹ظ…ط±',
  id,
  'طھظ„ط§ظˆط©',
  '23',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 214. ظٹط²ظ† ط§ظ„ط®ط§ظ„ط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† ط§ظ„ط®ط§ظ„ط¯',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 215. ظ…ط­ظ…ط¯ ط¥ط¨ط±ط§ظ‡ظٹظ… ط¹ظ…ظˆط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¥ط¨ط±ط§ظ‡ظٹظ… ط¹ظ…ظˆط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 216. ظٹط²ظ† ط®ط¶ظٹط± 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† ط®ط¶ظٹط± ',
  id,
  'طھظ„ط§ظˆط©',
  '17',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 217. ط²ظƒط±ظٹط§ ظ…ظ„ط® 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظƒط±ظٹط§ ظ…ظ„ط® ',
  id,
  'طھظ„ط§ظˆط©',
  '14 ظ…ط±ط­ظ„ط©',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 218. ظٹط²ظ† طھظ†ط§ط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† طھظ†ط§ط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '13',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 219. ظپط§ط±ظˆظ‚ ط´ظˆظƒ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظپط§ط±ظˆظ‚ ط´ظˆظƒ',
  id,
  'طھظ„ط§ظˆط©',
  '16',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 220. ط¨ظƒط±ظٹ ط­ظٹط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ظƒط±ظٹ ط­ظٹط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '6',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 221. ط²ظٹظ† ظ…ظ„ط§ط­
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹظ† ظ…ظ„ط§ط­',
  id,
  'طھظ„ط§ظˆط©',
  '9',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 222. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ظ†ط§طµط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ظ†ط§طµط±',
  id,
  'طھظ„ط§ظˆط©',
  '7',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 223. ظٹظˆط³ظپ ط¹ط¨ظٹط¯ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ط¹ط¨ظٹط¯ظˆ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 224. ظٹظˆط³ظپ ط§ط؛ط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ط§ط؛ط§',
  id,
  'طھظ„ط§ظˆط©',
  '9',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 225. ط§ط­ظ…ط¯ ط­ظ…ظˆظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط­ظ…ظˆظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 226. طھظٹظ… ظ‡ظ„ط§ظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طھظٹظ… ظ‡ظ„ط§ظ„',
  id,
  'طھظ„ط§ظˆط©',
  '8',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 227. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط¥ط³ظ…ط§ط¹ظٹظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط¥ط³ظ…ط§ط¹ظٹظ„',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© ط§ظ„ط¹ط´ط±ط©',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 228. ظٹط²ظ† طµظˆظپظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† طµظˆظپظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 229. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط¨ط§ط¯ظ†ط¬ظƒظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط¨ط§ط¯ظ†ط¬ظƒظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 230. ط¹ظ…ط± ظ†ظ‚ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ظ†ظ‚ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 5',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 231. ط±ط´ط¯ظٹ ط¬ط§ظ†ط§طھ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط±ط´ط¯ظٹ ط¬ط§ظ†ط§طھ',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 5',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 232. ظ…طµط·ظپظ‰ ط´ط­ظ†ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ط´ط­ظ†ط©',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 233. ط¹ظ„ظٹ ط±ط´ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ„ظٹ ط±ط´ظٹط¯',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 234. ط¹ظ…ط± ط¹ظˆظپظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط¹ظˆظپظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 235. ط£ط­ظ…ط¯ ظ…ط¹ط§ط²
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط£ط­ظ…ط¯ ظ…ط¹ط§ط²',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 236. ط§ط­ظ…ط¯ ط²ظٹظ† ظƒط¨ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط²ظٹظ† ظƒط¨ط©',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظˆظ„  ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 237. ظ…ط­ظ…ط¯ ط§ظٹظ…ظ† ظپط­ط§ظ… 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط§ظٹظ…ظ† ظپط­ط§ظ… ',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 238. ظٹط§ط³ظٹظ† ط³ظ„ط§ظ…ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط§ط³ظٹظ† ط³ظ„ط§ظ…ط©',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 239. ظ…ط­ظ…ظˆط¯ ط³ظˆظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط³ظˆظٹط¯',
  id,
  'طھظ„ط§ظˆط©',
  '9',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 240. ط³ظٹظپ ط§ظ„ط¯ظٹظ† ظ‡ظ†ط§ظ†ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ظٹظپ ط§ظ„ط¯ظٹظ† ظ‡ظ†ط§ظ†ظˆ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 15 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 241. ظ‡ط§ط´ظ… طھظˆظ…ط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ‡ط§ط´ظ… طھظˆظ…ط§',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 242. ط³ظ…ظٹط± ط¨ط§ط´ ط¢ط؛ط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ظ…ظٹط± ط¨ط§ط´ ط¢ط؛ط§',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظ„ط§ظˆظ„',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 243. ظ…ط­ظ…ظˆط¯ ط­ظ…ظٹط¯ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط­ظ…ظٹط¯ط©',
  id,
  'طھظ„ط§ظˆط©',
  'طھط¨ط§ط±ظƒ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 244. ط¹ط¨ط¯ ط§ظ„ظ„ظ‡ ط­ظ…ظٹط¯ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ظ„ظ‡ ط­ظ…ظٹط¯ط©',
  id,
  'طھظ„ط§ظˆط©',
  'طھط¨ط§ط±ظƒ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 245. ط¹ط¨ط¯ ط§ظ„ظƒط±ظٹظ… ط®ظٹط²ط±ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ظƒط±ظٹظ… ط®ظٹط²ط±ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  'ط¹ظ… ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 246. ط¹ظ‚ظٹظ„ ط®ظٹط²ط±ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ‚ظٹظ„ ط®ظٹط²ط±ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 247. ظ…ط­ظ…ط¯ ظˆط¬ظٹظ‡ ط­ظ…طµظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظˆط¬ظٹظ‡ ط­ظ…طµظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '5 ط؛ظٹط¨ط§ ',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 248. ظپط¤ط§ط¯ ط®ط±ط§ظپط§ظ† 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظپط¤ط§ط¯ ط®ط±ط§ظپط§ظ† ',
  id,
  'طھظ„ط§ظˆط©',
  'ط؛ظٹط± ظ…ط­ط¯ط¯',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 249. ظ…ط­ظ…ط¯ ط¹ط§ط´ظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¹ط§ط´ظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- 250. ظٹط²ظ† ط¹ط§ط´ظˆط± 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† ط¹ط§ط´ظˆط± ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  NULL
FROM circles 
WHERE name = 'ط¯ظˆط± ط§ظ„ط§ظ†طھط¸ط§ط±';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
