-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 4 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 151. ط¨ط¯ط± طµظˆظپظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ط¯ط± طµظˆظپظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 152. ط¹ظ…ط± ظ…ظ„ظ‚ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ظ…ظ„ظ‚ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 153. ظ…ط­ظ…ط¯ ط¬ظٹظƒظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¬ظٹظƒظˆ',
  id,
  'طھظ„ط§ظˆط©',
  '25',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 154. ظ†ط²ط§ط± ظ‚ط·ط§ظٹط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ†ط²ط§ط± ظ‚ط·ط§ظٹط©',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 155. ط¥ط¨ط±ط§ظ‡ظٹظ… طµظˆط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… طµظˆط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '23',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 156. ط§ظƒط±ظ… ظ‡ظ„ط§ظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظƒط±ظ… ظ‡ظ„ط§ظ„',
  id,
  'طھظ„ط§ظˆط©',
  '22',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 157. ط³ط§ط·ط¹ ط´ظ‡ط¨ظ†ط¯ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط§ط·ط¹ ط´ظ‡ط¨ظ†ط¯ط±',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 158. ظ…ط­ظ…ط¯ ط²ظٹظ† ط¯ظ…ظ„ط®ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط²ظٹظ† ط¯ظ…ظ„ط®ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 159. ط£ط­ظ…ط¯ ط´ط§ظ…ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط£ط­ظ…ط¯ ط´ط§ظ…ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 160. ط¹ظ„ظٹ ط¯ط¹ط¨ظˆظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ„ظٹ ط¯ط¹ط¨ظˆظ„',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 161. ظ…ط­ظ…ظˆط¯ ط§ظ„ط­ط³ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط§ظ„ط­ط³ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '19',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 162. ظˆظ„ظٹط¯ ظپط­ط§ظ…
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆظ„ظٹط¯ ظپط­ط§ظ…',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 163. ظ…ط­ظ…ظˆط¯ ط¬ط¹ط±ظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط¬ط¹ط±ظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظ„ط³ط§ط¯ط³',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 164. ط¹ط¨ط¯ط§ظ„ط­ظٹ ط±ظƒط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط­ظٹ ط±ظƒط¨ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 165. طھظٹظ… ظ†ظ‚ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طھظٹظ… ظ†ظ‚ط§ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 166. ط³ط¹ط¯ ظ†ط¬ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط¹ط¯ ظ†ط¬ط§ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 167. ط¹ظ…ط± ط¯ط¨ظ„ظˆظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط¯ط¨ظ„ظˆظ†ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 168. ط²ظƒط±ظٹط§ ظ‚ط±ظ…ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظƒط±ظٹط§ ظ‚ط±ظ…ط§ظ†',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 169. ظ…طµط·ظپظ‰ ط¹ظ‚ط§ط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ط¹ظ‚ط§ط¯',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ظ†ظ‡ط§ظٹط© ط§ظ„طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 170. ط¨ط§ط³ظ„ ط؛ط²ط§ظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ط§ط³ظ„ ط؛ط²ط§ظ„',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 171. ظ…ط­ظ…ط¯ ط¯ط¨ظ„ظˆظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¯ط¨ظ„ظˆظ†ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 172. ظ…ط­ظ…ط¯ ظ…ط±ظƒظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ…ط±ظƒظ†',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 173. ظٹط§ط³ط± ط¹ظ‚ط§ط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط§ط³ط± ط¹ظ‚ط§ط¯',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 174. ظ…ط­ظ…ط¯ ظ…ظٹط§ط± ط´ط¹ط´ط§ط¹ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ…ظٹط§ط± ط´ط¹ط´ط§ط¹ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 175. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظپظ„ط§ط­ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظپظ„ط§ط­ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 176. ط¹ظ…ط± ط®ط¶ط± ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط®ط¶ط± ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 177. ط¥ط¨ط±ط§ظ‡ظٹظ… ظ…ط­ظٹظ…ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… ظ…ط­ظٹظ…ظٹط¯',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 178. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظپط¯ط§ظˆظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظپط¯ط§ظˆظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 179. ظ…ظˆط³ظ‰ ط§ظ„ظ„ظˆط§ط¬
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ظˆط³ظ‰ ط§ظ„ظ„ظˆط§ط¬',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 180. ط´ظ‡ظ… ط±ظƒط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط´ظ‡ظ… ط±ظƒط¨ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ظˆط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 181. ط­ط³ظ† ط¨ط§ط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ظ† ط¨ط§ط¨ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 182. ط³ط§ظ…ط± ط§ظ„ط³ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط§ظ…ط± ط§ظ„ط³ظٹط¯',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 183. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط§ظ„ط³ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط§ظ„ط³ظٹط¯',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 184. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط­ظ…ظٹط¯ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط­ظ…ظٹط¯ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 185. ظ†ظˆط± طµط؛ظٹط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ†ظˆط± طµط؛ظٹط±',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 186. ط§ط¨ط±ط§ظ‡ظٹظ… طµط¨ط§ط؛
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¨ط±ط§ظ‡ظٹظ… طµط¨ط§ط؛',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 187. ط¨ظƒط±ظٹ ظ…ط¨ظٹط¶
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ظƒط±ظٹ ظ…ط¨ظٹط¶',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 188. ط¹ظ…ط± ط¹ط§ط´ظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط¹ط§ط´ظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 189. ط¥ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¨ط±ظƒط§ظˆظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¨ط±ظƒط§ظˆظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 190. طھظٹظ… ط´ط±ظٹظپط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طھظٹظ… ط´ط±ظٹظپط©',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 191. ط¹ط¨ط¯ط§ظ„ط­ظ…ظٹط¯ ط­ط±ظٹط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط­ظ…ظٹط¯ ط­ط±ظٹط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 192. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط®ظ†ط¯ظ‚ط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط®ظ†ط¯ظ‚ط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 193. ط¹ط¨ط¯ط§ظ„ظ‡ط§ط¯ظٹ ط­ظٹط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‡ط§ط¯ظٹ ط­ظٹط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 194. ظ…ط­ظ…ط¯ ط§ظ…ظٹظ† ظ†ط¬ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط§ظ…ظٹظ† ظ†ط¬ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 195. ط²ظٹط¯ ط´ظٹط·
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط´ظٹط·',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 196. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط®ظˆط¬ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط®ظˆط¬ط©',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 197. ظ…ط­ظ…ط¯ ط¹ظ„ظٹ ظ‚ط·ط§ظٹط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¹ظ„ظٹ ظ‚ط·ط§ظٹط©',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 198. ظٹظˆط³ظپ ط®ظٹط§ط·
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ط®ظٹط§ط·',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 199. ظ…ط­ظ…ط¯ ط±ط³ظ„ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط±ط³ظ„ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- 200. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ط·ط±ط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ط·ط±ط´',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© ط§ظ„ط¹ط´ط±ظٹظ†',
  'ط§ظ„ط£ط³طھط§ط°: ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 15 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
