-- ط§ط³طھظٹط±ط§ط¯ ط§ظ„ط·ظ„ط§ط¨ - ط§ظ„ط¬ط²ط، 2 ظ…ظ† 6
-- ظ‚ظ… ط¨ظ†ط³ط® ظ‡ط°ط§ ط§ظ„ظƒظˆط¯ ظƒط§ظ…ظ„ط§ظ‹ ظˆظ„طµظ‚ظ‡ ظپظٹ SQL Editor ظپظٹ Supabase
-- طھط£ظƒط¯ ظ…ظ† طھط´ط؛ظٹظ„ ط³ظƒط±ظٹط¨طھ ط§ظ„ط­ظ„ظ‚ط§طھ ظˆط§ظ„ط£ط³ط§طھط°ط© ط£ظˆظ„ط§ظ‹!


-- 51. ظ†ط¬ظٹط¨ ط´ظٹط® ط§ظ„ط¹ط´ط±ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ†ط¬ظٹط¨ ط´ظٹط® ط§ظ„ط¹ط´ط±ط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 52. ط§ظ†ط³ ظ†ط¬ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ†ط³ ظ†ط¬ط§ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 53. ط­ط³ظ† ظ†ط¬ط§ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط­ط³ظ† ظ†ط¬ط§ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 54. ظ…ط­ظ…ط¯ ظˆط±ط¯ ط¨ط±طµط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظˆط±ط¯ ط¨ط±طµط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 55. طھظٹظ… ط§ظ„ظ„ظ‡ ط¨ظٹظƒ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'طھظٹظ… ط§ظ„ظ„ظ‡ ط¨ظٹظƒ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 56. ط¹ظ…ط± ظ‚ط¨ظ„ط§ظˆظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ظ‚ط¨ظ„ط§ظˆظٹ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 57. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ظ‚ط¨ظ„ط§ظˆظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ظ‚ط¨ظ„ط§ظˆظٹ ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 58. ظٹط§ط³ط± ط¯ط¨ط§ط؛ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط§ط³ط± ط¯ط¨ط§ط؛ ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 59. ط²ظٹط¯ ط§ط¨ظˆ ط´ط¹ط±
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظٹط¯ ط§ط¨ظˆ ط´ط¹ط±',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھط¨ط§ط±ظƒ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 60. ط§ط¯ظ… ظ…ط±ظƒظ† 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¯ظ… ظ…ط±ظƒظ† ',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'ط¹ظ… ',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 61. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط²ط¨ط¯ظٹط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط²ط¨ط¯ظٹط©',
  id,
  'طھظ…ظ‡ظٹط¯ظٹ',
  'طھظ…ظ‡ظٹط¯',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ظپطھظˆط­'
FROM circles 
WHERE name = 'طھط£ط³ظٹط³ ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 62. ط¬ظ…ط§ظ„ ط§ظ„ط¯ظٹظ† ظ‚طµط§ط¨
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¬ظ…ط§ظ„ ط§ظ„ط¯ظٹظ† ظ‚طµط§ط¨',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 63. ظٹط²ظ† ط·ط­ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط²ظ† ط·ط­ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 64. ط¹ظ…ط± ط®ظˆط¬ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط®ظˆط¬ط©',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 65. ظپظˆط²ظٹ ط¨ط§ط²ط±ط¨ط§ط´ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظپظˆط²ظٹ ط¨ط§ط²ط±ط¨ط§ط´ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 66. ظ…ط­ظ…ط¯ ط¯ظ‚ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¯ظ‚ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 67. ظٹظˆط³ظپ ظ†ط¯ط§ظپ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظˆط³ظپ ظ†ط¯ط§ظپ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 68. ط§ط­ظ…ط¯ ط­ط§ط¬ ط±ط¨ظٹط¹
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط­ط§ط¬ ط±ط¨ظٹط¹',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 69. ط²ظƒط±ظٹط§ ط¨ظ†ط§
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط²ظƒط±ظٹط§ ط¨ظ†ط§',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 5',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 70. ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط´ط§ط؛ظˆط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ„ظ‡ ط´ط§ط؛ظˆط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 71. ط¹ظ…ط± ط§ظ„ط®ظ„ظپ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط§ظ„ط®ظ„ظپ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 72. ظ…ط¬ط¯ ط§ظ„ط¯ظٹظ† ط­ظٹط²ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط¬ط¯ ط§ظ„ط¯ظٹظ† ط­ظٹط²ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 73. ظ…ط­ظ…ط¯ طµط¨ط§ط؛
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ طµط¨ط§ط؛',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 74. ظ…ط­ظ…ط¯ ظ†طµط± ط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ†طµط± ط¨ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 75. ظ…ط­ظ…ط¯ ظ†ظˆط± ط¯ط­ظ„ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ†ظˆط± ط¯ط­ظ„ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظˆظ„  ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 76. ظٹظ…ط§ظ† ظ…ظ‡ظ…ظ„ط§طھ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹظ…ط§ظ† ظ…ظ‡ظ…ظ„ط§طھ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 77. ظ…ط­ظ…ط¯ ظپط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظپط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 78. ط±ظˆط§ط¯ ط®ط¨ط§ط²ط© 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط±ظˆط§ط¯ ط®ط¨ط§ط²ط© ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 79. ط§ط³ظ„ط§ظ… ط¨ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط³ظ„ط§ظ… ط¨ظٹ ',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 80. ط§ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¨ظƒط±ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ط¨ظƒط±ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 81. ط؛ظٹط§ط« ظ…ط±ط³طھط§ظ†ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط؛ظٹط§ط« ظ…ط±ط³طھط§ظ†ظٹ ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ط§ط­ظ…ط¯ ط§ط¹ظ…ظ‡'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ';

-- 82. ط¨ط¯ط± ط±ط³ظ„ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¨ط¯ط± ط±ط³ظ„ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 83. ط¹ظ…ط± ط¹ظ„ظˆط´ ط¹ظ„ظٹ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ظ…ط± ط¹ظ„ظˆط´ ط¹ظ„ظٹ ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 84. ظ…ط­ظ…ط¯ ط±ط¶ظˆط§ظ† ط¨ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط±ط¶ظˆط§ظ† ط¨ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 85. ظ…ط­ظ…ط¯ ط¹طµظ„ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¹طµظ„ط©',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظˆظ„  ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 86. ظ…ط­ظ…ط¯ ظ†ط°ظٹط± ط­ط¨ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ†ط°ظٹط± ط­ط¨ظˆ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 87. ط§ط­ظ…ط¯ ط´ظˆظ‚ظٹ ط§ظ„طµظˆط­
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط­ظ…ط¯ ط´ظˆظ‚ظٹ ط§ظ„طµظˆط­',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 88. ط§ط³ط¹ط¯ ط®ظˆط¬ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط³ط¹ط¯ ط®ظˆط¬ط©',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 89. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط¯ط±ط§ظˆ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ ط¯ط±ط§ظˆ',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظˆظ„  ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 90. ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ طµط¨ط§ط؛
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ط؛ظ†ظٹ طµط¨ط§ط؛',
  id,
  'طھظ„ط§ظˆط©',
  '1',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 91. ظˆظ„ظٹط¯ طµط§ط¨ظˆظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظˆظ„ظٹط¯ طµط§ط¨ظˆظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  'ط§ظˆظ„  ط®ظ…ط³ط©',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 92. ظٹط§ط³ط± ط´ظٹط® ط¨ط³ط§طھظ†ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظٹط§ط³ط± ط´ظٹط® ط¨ط³ط§طھظ†ط©',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 93. ط·ط§ط±ظ‚ طھظˆظ…ط§ظ†
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط·ط§ط±ظ‚ طھظˆظ…ط§ظ†',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 94. ظ…ط­ظ…ط¯ ط¨طµط·ظٹظ‚ط©
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ط¨طµط·ظٹظ‚ط©',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 95. ظ…طµط·ظپظ‰ ط¹ظ‚ط§ط¯
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ط¹ظ‚ط§ط¯',
  id,
  'طھظ„ط§ظˆط©',
  'ظ…ط±ط­ظ„ط© 5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 96. ظ…طµط·ظپظ‰ ظپط§ظ†ظٹ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…طµط·ظپظ‰ ظپط§ظ†ظٹ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 97. ظ…ط­ظ…ط¯ ظ†ط¨ظٹظ„ ط¹ط·ط§ط± 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ظ…ط­ظ…ط¯ ظ†ط¨ظٹظ„ ط¹ط·ط§ط± ',
  id,
  'طھظ„ط§ظˆط©',
  '5',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 98. ط§ظ…ظٹط± ط¯ط¨ط§ط؛ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ظ…ظٹط± ط¯ط¨ط§ط؛ ',
  id,
  'طھظ„ط§ظˆط©',
  '3',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 99. ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط¹ظƒ 
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط¹ط¨ط¯ط§ظ„ظ‚ط§ط¯ط± ط¹ظƒ ',
  id,
  'طھظ„ط§ظˆط©',
  '4',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- 100. ط§ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ظ†ط§ط´ظپ
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  'ط§ط¨ط±ط§ظ‡ظٹظ… ط§ظ„ظ†ط§ط´ظپ',
  id,
  'طھظ„ط§ظˆط©',
  '2',
  'ط§ظ„ط£ط³طھط§ط°: ظٹط­ظٹظ‰ ط´ط¹ظٹط¨'
FROM circles 
WHERE name = 'ظ…ظ† 1 ط§ظ„ظ‰ 5 ظ…ط³ط§ط¦ظٹ ظپطµظ„ظٹ 2';

-- ظ„ظ„طھط­ظ‚ظ‚ ظ…ظ† ط¹ط¯ط¯ ط§ظ„ط·ظ„ط§ط¨ ط§ظ„ظ…ط¶ط§ظپظٹظ† ظپظٹ ظ‡ط°ط§ ط§ظ„ط¬ط²ط،
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE group_name = 'ط§ظ„ظپظˆط¬ ط§ظ„ظ…ط³ط§ط¦ظٹ'
);
