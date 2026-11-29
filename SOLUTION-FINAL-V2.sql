-- ✅ الحل النهائي النسخة 2 - استيراد الفوج المسائي
-- انسخ والصق هذا الكود كاملاً في Supabase SQL Editor

-- =======================
-- 1. إضافة الأساتذة
-- =======================
INSERT INTO teachers (name, username, password) VALUES
('فوزي قاوجي', 'فوزي_قاوجي', '123456'),
('امين اطرش', 'امين_اطرش', '123456'),
('احمد فتوح', 'احمد_فتوح', '123456'),
('احمد اعمه', 'احمد_اعمه', '123456'),
('يحيى شعيب', 'يحيى_شعيب', '123456'),
('عبد الرحمن شعيب', 'عبد_الرحمن_شعيب', '123456'),
('منير قطاع', 'منير_قطاع', '123456'),
('سعيد حياني', 'سعيد_حياني', '123456'),
('عبد القادر قصاب', 'عبد_القادر_قصاب', '123456'),
('عبد القادر حياني', 'عبد_القادر_حياني', '123456'),
('نور فيض الله', 'نور_فيض_الله', '123456'),
('أحمد عزيزي', 'أحمد_عزيزي', '123456')
ON CONFLICT (username) DO NOTHING;

-- =======================
-- 2. إضافة الحلقات
-- =======================
DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'فوزي_قاوجي';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس متنوع الافواج') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس متنوع الافواج', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'امين_اطرش';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'احمد_فتوح';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي فصلي 2') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي فصلي 2', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'احمد_اعمه';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'يحيى_شعيب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي 2') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي فصلي 2', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'عبد_الرحمن_شعيب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 6 الى 10 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 6 الى 10 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'منير_قطاع';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 11 الى 20 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 11 الى 20 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'سعيد_حياني';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 21 الى الجلاء مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 21 الى الجلاء مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'عبد_القادر_قصاب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'عبد_القادر_حياني';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'نور_فيض_الله';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 6 الى 10 مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 6 الى 10 مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE username = 'أحمد_عزيزي';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 11 الى الجلاء مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 11 الى الجلاء مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

-- =======================
-- 3. ربط الأساتذة بالحلقات
-- =======================
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'تأسيس متنوع الافواج') WHERE username = 'فوزي_قاوجي';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'تأسيس مسائي فصلي') WHERE username = 'امين_اطرش';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'تأسيس مسائي فصلي 2') WHERE username = 'احمد_فتوح';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي') WHERE username = 'احمد_اعمه';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي 2') WHERE username = 'يحيى_شعيب';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 6 الى 10 مسائي فصلي') WHERE username = 'عبد_الرحمن_شعيب';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 11 الى 20 مسائي فصلي') WHERE username = 'منير_قطاع';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 21 الى الجلاء مسائي فصلي') WHERE username = 'سعيد_حياني';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'تأسيس مسائي دائم') WHERE username = 'عبد_القادر_قصاب';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 1 الى 5 مسائي دائم') WHERE username = 'عبد_القادر_حياني';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 6 الى 10 مسائي دائم') WHERE username = 'نور_فيض_الله';
UPDATE teachers SET circle_id = (SELECT id FROM circles WHERE name = 'من 11 الى الجلاء مسائي دائم') WHERE username = 'أحمد_عزيزي';

-- =======================
-- ✅ التحقق
-- =======================
SELECT t.name AS "الأستاذ", c.name AS "الحلقة", c.group_name AS "الفوج"
FROM teachers t LEFT JOIN circles c ON t.circle_id = c.id
WHERE t.username IN ('فوزي_قاوجي','امين_اطرش','احمد_فتوح','احمد_اعمه','يحيى_شعيب','عبد_الرحمن_شعيب','منير_قطاع','سعيد_حياني','عبد_القادر_قصاب','عبد_القادر_حياني','نور_فيض_الله','أحمد_عزيزي')
ORDER BY t.name;
