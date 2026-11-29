-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط£ط³ط§طھط°ط© - ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ط£ظˆظ„ط§ظ‹!


-- 1. ظپظˆط²ظٹ ظ‚ط§ظˆط¬ظٹ
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ظپظˆط²ظٹ ظ‚ط§ظˆط¬ظٹ',
  'ظپظˆط²ظٹ_ظ‚ط§ظˆط¬ظٹ',
  '123456',
  id
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬'
ON CONFLICT (username) DO NOTHING;

-- 2. ط§ظ…ظٹظ† ط§ط·ط±ط´
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط§ظ…ظٹظ† ط§ط·ط±ط´',
  'ط§ظ…ظٹظ†_ط§ط·ط±ط´',
  '123456',
  id
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ'
ON CONFLICT (username) DO NOTHING;

-- 3. ط§ط­ظ…ط¯ ظپطھظˆط­
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط§ط­ظ…ط¯ ظپطھظˆط­',
  'ط§ط­ظ…ط¯_ظپطھظˆط­',
  '123456',
  id
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2'
ON CONFLICT (username) DO NOTHING;

-- 4. ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡',
  'ط§ط­ظ…ط¯_ط§ط¹ظ…ظ‡',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ'
ON CONFLICT (username) DO NOTHING;

-- 5. ظٹط­ظٹظ‰ ط´ط¹ظٹط¨
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ظٹط­ظٹظ‰ ط´ط¹ظٹط¨',
  'ظٹط­ظٹظ‰_ط´ط¹ظٹط¨',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2'
ON CONFLICT (username) DO NOTHING;

-- 6. ط¹ط¨ط¯ ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨',
  'ط¹ط¨ط¯_ط§ظ„ط±ط­ظ…ظ†_ط´ط¹ظٹط¨',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ'
ON CONFLICT (username) DO NOTHING;

-- 7. ظ…ظ†ظٹط± ظ‚ط·ط§ط¹
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ظ…ظ†ظٹط± ظ‚ط·ط§ط¹',
  'ظ…ظ†ظٹط±_ظ‚ط·ط§ط¹',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 11 ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ'
ON CONFLICT (username) DO NOTHING;

-- 8. ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ',
  'ط³ط¹ظٹط¯_ط­ظٹط§ظ†ظٹ',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ'
ON CONFLICT (username) DO NOTHING;

-- 9. ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ظ‚طµط§ط¨
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ظ‚طµط§ط¨',
  'ط¹ط¨ط¯_ط§ظ„ظ‚ط§ط¯ط±_ظ‚طµط§ط¨',
  '123456',
  id
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…'
ON CONFLICT (username) DO NOTHING;

-- 10. ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ظ‚ط§ط¯ط± ط­ظٹط§ظ†ظٹ',
  'ط¹ط¨ط¯_ط§ظ„ظ‚ط§ط¯ط±_ط­ظٹط§ظ†ظٹ',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…'
ON CONFLICT (username) DO NOTHING;

-- 11. ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ظ†ظˆط± ظپظٹط¶ ط§ظ„ظ„ظ‡',
  'ظ†ظˆط±_ظپظٹط¶_ط§ظ„ظ„ظ‡',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…'
ON CONFLICT (username) DO NOTHING;

-- 12. ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  'ط£ط­ظ…ط¯ ط¹ط²ظٹط²ظٹ',
  'ط£ط­ظ…ط¯_ط¹ط²ظٹط²ظٹ',
  '123456',
  id
FROM circles 
WHERE name = 'ظ…ظ† 11 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ط¯ط§ط¦ظ…'
ON CONFLICT (username) DO NOTHING;

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط§ظ„ظ†طھظٹط¬ط©
SELECT t.id, t.name, t.username, c.name as circle_name 
FROM teachers t 
LEFT JOIN circles c ON t.circle_id = c.id 
WHERE c.group = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ' 
ORDER BY t.name;
