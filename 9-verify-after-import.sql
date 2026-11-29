-- ✅ سكريبت التحقق بعد الاستيراد
-- شغّل هذا الكود بعد الانتهاء من جميع الملفات

-- 1. ملخص سريع
SELECT 
  'الحلقات' as type,
  COUNT(*) as total,
  '12' as expected,
  CASE WHEN COUNT(*) = 12 THEN '✅' ELSE '❌' END as status
FROM circles 
WHERE group_name = 'الفوج المسائي'

UNION ALL

SELECT 
  'الأساتذة',
  COUNT(*),
  '12',
  CASE WHEN COUNT(*) = 12 THEN '✅' ELSE '❌' END
FROM teachers 
WHERE circle_id IN (SELECT id FROM circles WHERE group_name = 'الفوج المسائي')

UNION ALL

SELECT 
  'الطلاب',
  COUNT(*),
  '279',
  CASE WHEN COUNT(*) = 279 THEN '✅' ELSE '❌' END
FROM students 
WHERE circle_id IN (SELECT id FROM circles WHERE group_name = 'الفوج المسائي');

-- 2. تفاصيل كل حلقة
SELECT 
  c.name as "اسم الحلقة",
  t.name as "الأستاذ",
  t.username as "اسم المستخدم",
  COUNT(DISTINCT s.id) as "عدد الطلاب"
FROM circles c
LEFT JOIN teachers t ON c.id = t.circle_id
LEFT JOIN students s ON c.id = s.circle_id
WHERE c.group_name = 'الفوج المسائي'
GROUP BY c.id, c.name, t.name, t.username
ORDER BY c.name;

-- 3. التحقق من وجود أساتذة بدون حلقات
SELECT 
  t.name as "أستاذ بدون حلقة",
  t.username
FROM teachers t
WHERE t.circle_id IS NULL
  AND t.username IN (
    'فوزي_قاوجي', 'امين_اطرش', 'احمد_فتوح', 'احمد_اعمه',
    'يحيى_شعيب', 'عبد_الرحمن_شعيب', 'منير_قطاع', 'سعيد_حياني',
    'عبد_القادر_قصاب', 'عبد_القادر_حياني', 'نور_فيض_الله', 'أحمد_عزيزي'
  );

-- 4. التحقق من وجود طلاب بدون حلقات
SELECT 
  COUNT(*) as "طلاب بدون حلقة (يجب أن يكون 0)"
FROM students s
WHERE s.circle_id IS NULL
  AND s.notes LIKE '%الأستاذ:%';

-- 5. عدد الطلاب حسب المستوى
SELECT 
  level as "المستوى",
  COUNT(*) as "العدد"
FROM students
WHERE circle_id IN (SELECT id FROM circles WHERE group_name = 'الفوج المسائي')
GROUP BY level
ORDER BY level;

-- إذا كانت جميع الأرقام صحيحة، فقد تم الاستيراد بنجاح! 🎉
