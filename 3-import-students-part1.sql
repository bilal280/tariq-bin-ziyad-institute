-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 1 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 1. ط¬ظˆط¯ طµظˆظپظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ظˆط¯ طµظˆظپظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 2. ط­ط³ط§ظ†  ظ†ط­ط§ط³
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ط§ظ†  ظ†ط­ط§ط³',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 3. ط²ظٹط¯ ط¹ط¨ط¯ط§ظ„ط®ط§ظ„ظ‚
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط¹ط¨ط¯ط§ظ„ط®ط§ظ„ظ‚',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 4. ط´ظ‡ظ… ط¹ط§طµظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط´ظ‡ظ… ط¹ط§طµظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 5. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط§ظ„ط¬ط§طھظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط§ظ„ط¬ط§طھظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 6. ط¹ظ‚ط¨ط© ظ‚ظٹط±ظˆط²
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ‚ط¨ط© ظ‚ظٹط±ظˆط²',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 7. ظ„ظٹط« ط¯ظ…ظ„ط®ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ„ظٹط« ط¯ظ…ظ„ط®ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 8. ظ…ط­ظ…ط¯ ط¯ظ…ظ„ط®ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¯ظ…ظ„ط®ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 9. ظ…طµط·ظپظ‰ ط¯ط¨ط§ط³
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ط¯ط¨ط§ط³',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 10. ظ†ظ‡ط§ط¯ ظ‡ط§ظƒط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ†ظ‡ط§ط¯ ظ‡ط§ظƒط§',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 11. ظ…ط­ظ…ط¯ ظ‚طµط§طµ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ‚طµط§طµ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 12. ط¨ط±ط§ط، ط¯ظ†ط¨ط±ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ط±ط§ط، ط¯ظ†ط¨ط±ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 13. ط¹ظ„ظٹ ط¹ط²ظٹط²ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ„ظٹ ط¹ط²ظٹط²ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 14. ط£ط­ظ…ط¯ ظƒظ„ط§ظ„ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط£ط­ظ…ط¯ ظƒظ„ط§ظ„ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 15. ط¥ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¹ظ„ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¹ظ„ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 16. ط§ظ†ط³ ط¹ط±ط§ط¨ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ†ط³ ط¹ط±ط§ط¨ظٹ ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 17. ظ…ط­ظ…ط¯ ظƒطھظ„ظˆ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظƒطھظ„ظˆ ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 18. ظ…ط­ظ…ظˆط¯ ط­ظ…ظٹط¯ط© 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط­ظ…ظٹط¯ط© ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 19. ط¹ط¨ط¯ ط§ظ„ظ„ظ‡ ط­ظ…ظٹط¯ط© 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ ط§ظ„ظ„ظ‡ ط­ظ…ظٹط¯ط© ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  NULL
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…طھظ†ظˆط¹ ط§ظ„ط§ظپظˆط§ط¬';

-- 20. ط²ظٹط¯ ط¹ظˆظٹط¬ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط¹ظˆظٹط¬ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 21. ط²ظٹط¯ ط؛ط±ظٹط¨ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط؛ط±ظٹط¨ظˆ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ظ†ظ‡ط§ظٹط© ط§ظ„طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 22. ط·ط§ط±ظ‚ طµط§ط¨ظˆظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط·ط§ط±ظ‚ طµط§ط¨ظˆظ†ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 23. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظ„طµط§ظ„ط­
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظ„طµط§ظ„ط­',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 24. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ظˆظ‡ظٹط¨ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ظˆظ‡ظٹط¨ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 25. ط¹ظ„ظٹ ط±ط´ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ„ظٹ ط±ط´ظٹط¯',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 26. ط¹ظ…ط± ظ†ط·ط§ط­
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ظ†ط·ط§ط­',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 27. ظƒط±ظ… ط¹طµظ„ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظƒط±ظ… ط¹طµظ„ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 28. ظ…ط­ظ…ظˆط¯ ط­ط³ظƒظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط­ط³ظƒظ„',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 29. ظ…ظ†ط°ط± ظƒط±ظ…ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ظ†ط°ط± ظƒط±ظ…ط§ظ†',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 30. ظ…ظٹط§ط± ظ…ط³ظ„ظ…ط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ظٹط§ط± ظ…ط³ظ„ظ…ط§ظ†ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 31. ط§ط­ظ…ط¯ ط¨ظ„ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط¨ظ„ظٹط¯',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 32. ط¬ط§ط¯ ظ…ظ†طµظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ط§ط¯ ظ…ظ†طµظˆط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 33. ط³ط§ظ…ط± ط§ظ„ط£ط¹ط«ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط§ظ…ط± ط§ظ„ط£ط¹ط«ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 34. ط­ط³ظ† ط¯ظ‚ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ظ† ط¯ظ‚ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 35. طھظٹظ… ط°ظ‡ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طھظٹظ… ط°ظ‡ظ†ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 36. ط§ظ…ظٹط± ط­ط³ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ…ظٹط± ط­ط³ظˆ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 37. ط؛ط§ظ„ظٹ ظ†ط§ظˆظ„ظˆ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط؛ط§ظ„ظٹ ظ†ط§ظˆظ„ظˆ ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ظ†ظ‡ط§ظٹط© ط§ظ„طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 38. ط§ط¨ط±ط§ظ‡ظٹظ… ط§ط¨ط±ط§ظ‡ظٹظ… 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¨ط±ط§ظ‡ظٹظ… ط§ط¨ط±ط§ظ‡ظٹظ… ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 39. ظ…ط­ظ…ط¯ ط®ظˆط§طھظ…ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط®ظˆط§طھظ…ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 40. ط³ظ„ط·ط§ظ† ط·ط±ط´ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ظ„ط·ط§ظ† ط·ط±ط´ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 41. ظƒط±ظ… ظˆظ‡ظٹط¨ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظƒط±ظ… ظˆظ‡ظٹط¨ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ظ…ظٹظ† ط§ط·ط±ط´'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 42. ط؛ظٹط« ط´ط¹ط´ط§ط¹ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط؛ظٹط« ط´ط¹ط´ط§ط¹ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 43. ظپط§ط¦ط² ظ„ط¨ط§ط¨ظٹط¯ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظپط§ط¦ط² ظ„ط¨ط§ط¨ظٹط¯ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 44. ظ…ط­ظ…ط¯ ظ‡ظ†ط§ظ†ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ‡ظ†ط§ظ†ظˆ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 45. ظ…ط­ظ…ظˆط¯ ط³ظ„ط§ظ… ظ‚ط¨ظ†ط¶
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ ط³ظ„ط§ظ… ظ‚ط¨ظ†ط¶',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 46. ظ‡ط´ط§ظ… ط§ط´ظ‚ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ‡ط´ط§ظ… ط§ط´ظ‚ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 47. ظ…ط­ظ…ط¯ ط±ط¶ط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط±ط¶ط§',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 48. ظ…ط­ظ…ط¯ ط²ظƒظٹ ط¹ط¨ط¯ ط§ظ„ط®ط§ظ„ظ‚
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط²ظƒظٹ ط¹ط¨ط¯ ط§ظ„ط®ط§ظ„ظ‚',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 49. ظ…ط­ظ…ط¯ ط¬ظˆط¯ ط­ظ„ظˆط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¬ظˆط¯ ط­ظ„ظˆط¨ظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 50. ظƒط±ظٹظ… ط®ط±ط§ط·
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظƒط±ظٹظ… ط®ط±ط§ط·',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ…',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
