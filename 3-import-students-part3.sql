-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 3 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 101. ظ…ط­ظ…ط¯ طµط¨ط­ظٹ ط§ظ„ط§ظپظ†ط¯ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ طµط¨ط­ظٹ ط§ظ„ط§ظپظ†ط¯ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 102. ط¬ظ…ط§ظ„ ط³ط®ظٹط·ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ظ…ط§ظ„ ط³ط®ظٹط·ط©',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 103. ظˆط±ط¯ ط¥ط³ظ…ط§ط¹ظٹظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆط±ط¯ ط¥ط³ظ…ط§ط¹ظٹظ„',
  id,
  'طھظ„ط§ظˆط©',
  '8',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 104. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظ„ط¹ظ…ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط§ظ„ط¹ظ…ط±',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 105. ظ…ط­ظ…ط¯ ط§ظ„ط­ط³ظٹظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط§ظ„ط­ط³ظٹظ†',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 106. طµظ„ط§ط­ ط¹ط·ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طµظ„ط§ط­ ط¹ط·ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  '6',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 107. ظƒط§ظ…ظ„ ظ‚طµط§ط¨
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظƒط§ظ…ظ„ ظ‚طµط§ط¨',
  id,
  'طھظ„ط§ظˆط©',
  '6',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 108. ظ„ط·ظپظٹ ط§ظ„ط§ظ…ط§ظ…
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ„ط·ظپظٹ ط§ظ„ط§ظ…ط§ظ…',
  id,
  'طھظ„ط§ظˆط©',
  '7',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 109. ظ…ط­ظ…ط¯ ط¹ط²ظٹط²ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¹ط²ظٹط²ط©',
  id,
  'طھظ„ط§ظˆط©',
  '8',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 110. ظˆظ„ظٹط¯ ظ†ظ‚ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆظ„ظٹط¯ ظ†ظ‚ط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  '7',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 111. ظٹظˆط³ظپ ط´ط§ط؛ظˆط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ط´ط§ط؛ظˆط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '6',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 112. ط­ظ…ط²ط© ط­ظٹط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ظ…ط²ط© ط­ظٹط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 113. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط§ظ„ظ†ط§ظ‚ظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط§ظ„ظ†ط§ظ‚ظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '7',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 114. ظ…ط­ظ…ط¯ ط­ط§ظٹظƒ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط­ط§ظٹظƒ',
  id,
  'طھظ„ط§ظˆط©',
  'ط«ط§ظ†ظٹ ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 115. ظ…ط­ظ…ط¯ ط¯ظ„ظٹظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¯ظ„ظٹظ„',
  id,
  'طھظ„ط§ظˆط©',
  'ط«ط§ظ†ظٹ ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 116. ظٹط§ط³ظٹظ† ط¹ط¬ظ…
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط§ط³ظٹظ† ط¹ط¬ظ…',
  id,
  'طھظ„ط§ظˆط©',
  '9',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 117. ظ…ط­ظ…ظˆط¯ طھط±ظ…ط§ظ†ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ظˆط¯ طھط±ظ…ط§ظ†ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 118. ط³ط§ظ…ظٹ ط§ظ„ط£ط¹ط«ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط§ظ…ظٹ ط§ظ„ط£ط¹ط«ط±',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 119. ظ…ط­ظ…ط¯ ظ‚ط·ط§ظٹظپظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ‚ط·ط§ظٹظپظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 120. ط¹ط¨ط¯ط§ظ„ظ…ط¬ظٹط¯ ظ†ط§طµط± 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ…ط¬ظٹط¯ ظ†ط§طµط± ',
  id,
  'طھظ„ط§ظˆط©',
  '10',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 121. ط²ظƒط±ظٹط§ ط´ط¹ظٹط¨
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظƒط±ظٹط§ ط´ط¹ظٹط¨',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 6 ط§ظ„ظ‰ 10 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 122. ط§ط³ظ„ط§ظ… ط¯ط¹ط¨ظˆظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط³ظ„ط§ظ… ط¯ط¹ط¨ظˆظ„',
  id,
  'طھظ„ط§ظˆط©',
  '14',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 123. ظ…ط­ظ…ط¯ ط·ظٹظپظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط·ظٹظپظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '24',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 124. ط¹ط¨ط¯ط§ظ„ظ…ظ„ظƒ ظپط³طھظ‚
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ…ظ„ظƒ ظپط³طھظ‚',
  id,
  'طھظ„ط§ظˆط©',
  '15',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 125. ط¬ظ…ط§ظ„ ط³ط­ط³ظˆظ„
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ظ…ط§ظ„ ط³ط­ط³ظˆظ„',
  id,
  'طھظ„ط§ظˆط©',
  '18',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 126. ط®ط§ظ„ط¯ ط¹ط«ظ…ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط®ط§ظ„ط¯ ط¹ط«ظ…ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '18',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 127. ط¹ط¨ط¯ط§ظ„ط¬ظ„ظٹظ„ ظ…ط§ظ†ط¹ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط¬ظ„ظٹظ„ ظ…ط§ظ†ط¹ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 128. ط§ط­ظ…ط¯ ظƒط±ظ…ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ظƒط±ظ…ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 129. ط³ط§ط±ظٹط© ط±ظ†ط§ط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط³ط§ط±ظٹط© ط±ظ†ط§ط´',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 130. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظ…ط´ظ„ط­
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ظ…ط´ظ„ط­',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 131. ط¹ظ…ط± ط¯ط§ظٹط®
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط¯ط§ظٹط®',
  id,
  'طھظ„ط§ظˆط©',
  '18',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 132. ظ…ط­ظ…ط¯ ط¨ط§ط¨ظ„ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¨ط§ط¨ظ„ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '16',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 133. ط¥ط¨ط±ط§ظ‡ظٹظ… ط±ط³ظ„ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¥ط¨ط±ط§ظ‡ظٹظ… ط±ط³ظ„ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '17',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 134. ط­ط³ظٹظ† ط¯ظ…ظ„ط®ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ظٹظ† ط¯ظ…ظ„ط®ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© ط§ظ„ط¹ط´ط±ظٹظ†',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 135. ظٹظˆط³ظپ ظ‚طµظٹط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ظ‚طµظٹط±',
  id,
  'طھظ„ط§ظˆط©',
  '11',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 136. ط¹ظ„ظٹ ط¹ط²ظˆط²
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ„ظٹ ط¹ط²ظˆط²',
  id,
  'طھظ„ط§ظˆط©',
  '20',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 137. ظٹط²ظ† ط­ط²ظٹظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† ط­ط²ظٹظ†',
  id,
  'طھظ„ط§ظˆط©',
  '16',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 138. ط¹ط¯ظ†ط§ظ† ط­ط¨ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¯ظ†ط§ظ† ط­ط¨ظˆ',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© ط§ظ„ط¹ط´ط±ظٹظ†',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 139. ظ…ط±ظˆط§ظ† طھط§ظ…ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط±ظˆط§ظ† طھط§ظ…ط±',
  id,
  'طھظ„ط§ظˆط©',
  '16',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 140. ظپط±ط§ط³ طھط§ظ…ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظپط±ط§ط³ طھط§ظ…ط±',
  id,
  'طھظ„ط§ظˆط©',
  '16',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 141. ط§ظ…ظٹظ† ط·ظٹظپظˆط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ…ظٹظ† ط·ظٹظپظˆط±',
  id,
  'طھظ„ط§ظˆط©',
  '27',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 142. ط²ظٹط¯ ط§ظ„ط¹ظ…ط± 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط§ظ„ط¹ظ…ط± ',
  id,
  'طھظ„ط§ظˆط©',
  '13',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ظ†ظٹط± ظ‚ط·ط§ط¹'
FROM circles 
WHERE name = 'ظ…ظ† 11ط§ظ„ظ‰ 20 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 143. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط­ظٹط¯ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط­ظٹط¯ط±',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 144. ط²ظٹط¯ ط¯ظˆط±ط¯ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط¯ظˆط±ط¯ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '21',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 145. ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط­ظپط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط±ط­ظ…ظ† ط­ظپط§ط±',
  id,
  'طھظ„ط§ظˆط©',
  '25',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 146. ط§ط؛ظٹط¯ ط¶ط¨ظٹط·
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط؛ظٹط¯ ط¶ط¨ظٹط·',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 147. ط§ظ„ط§ظ† ط±ط´ظٹط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ„ط§ظ† ط±ط´ظٹط¯',
  id,
  'طھظ„ط§ظˆط©',
  '26',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 148. ط²ظٹظ† ط§ظ„ط¹ط§ط¨ط¯ظٹظ† ط¯ظˆظٹظ„ط§طھظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹظ† ط§ظ„ط¹ط§ط¨ط¯ظٹظ† ط¯ظˆظٹظ„ط§طھظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '24',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 149. ط§ط­ظ…ط¯ ظ…ظ„ظ‚ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ظ…ظ„ظ‚ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط¬ظ„ط§ط،',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 150. ط§ظ…ظٹط± ط¹ظƒط§ط´
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ…ظٹط± ط¹ظƒط§ط´',
  id,
  'طھظ„ط§ظˆط©',
  '23',
  'ط§ظ„ط£ط³طھط§ط°: ظ…ط­ظ…ط¯ ط³ط¹ظٹط¯ ط­ظٹط§ظ†ظٹ'
FROM circles 
WHERE name = 'ظ…ظ† 21 ط§ظ„ظ‰ ط§ظ„ط¬ظ„ط§ط، ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
