-- ✅ استيراد الفوج المسائي - النسخة الصحيحة
-- انسخ هذا الكود كاملاً والصقه في Supabase SQL Editor

-- =======================
-- 1. إضافة الأساتذة
-- =======================
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'فوزي قاوجي') THEN
    INSERT INTO teachers (name, password) VALUES ('فوزي قاوجي', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'امين اطرش') THEN
    INSERT INTO teachers (name, password) VALUES ('امين اطرش', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'احمد فتوح') THEN
    INSERT INTO teachers (name, password) VALUES ('احمد فتوح', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'احمد اعمه') THEN
    INSERT INTO teachers (name, password) VALUES ('احمد اعمه', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'يحيى شعيب') THEN
    INSERT INTO teachers (name, password) VALUES ('يحيى شعيب', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'عبد الرحمن شعيب') THEN
    INSERT INTO teachers (name, password) VALUES ('عبد الرحمن شعيب', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'منير قطاع') THEN
    INSERT INTO teachers (name, password) VALUES ('منير قطاع', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'سعيد حياني') THEN
    INSERT INTO teachers (name, password) VALUES ('سعيد حياني', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'عبد القادر قصاب') THEN
    INSERT INTO teachers (name, password) VALUES ('عبد القادر قصاب', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'عبد القادر حياني') THEN
    INSERT INTO teachers (name, password) VALUES ('عبد القادر حياني', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'نور فيض الله') THEN
    INSERT INTO teachers (name, password) VALUES ('نور فيض الله', '123456');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM teachers WHERE name = 'أحمد عزيزي') THEN
    INSERT INTO teachers (name, password) VALUES ('أحمد عزيزي', '123456');
  END IF;
END $$;

-- =======================
-- 2. إضافة الحلقات
-- =======================
DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'فوزي قاوجي';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس متنوع الافواج') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس متنوع الافواج', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'امين اطرش';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'احمد فتوح';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي فصلي 2') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي فصلي 2', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'احمد اعمه';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'يحيى شعيب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي فصلي 2') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي فصلي 2', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'عبد الرحمن شعيب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 6 الى 10 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 6 الى 10 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'منير قطاع';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 11 الى 20 مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 11 الى 20 مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'سعيد حياني';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 21 الى الجلاء مسائي فصلي') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 21 الى الجلاء مسائي فصلي', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'عبد القادر قصاب';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'تأسيس مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('تأسيس مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'عبد القادر حياني';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 1 الى 5 مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 1 الى 5 مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'نور فيض الله';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 6 الى 10 مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 6 الى 10 مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

DO $$
DECLARE v_teacher_id UUID; v_exists BOOLEAN;
BEGIN
  SELECT id INTO v_teacher_id FROM teachers WHERE name = 'أحمد عزيزي';
  SELECT EXISTS(SELECT 1 FROM circles WHERE name = 'من 11 الى الجلاء مسائي دائم') INTO v_exists;
  IF NOT v_exists THEN INSERT INTO circles (name, teacher_id, group_name) VALUES ('من 11 الى الجلاء مسائي دائم', v_teacher_id, 'الفوج المسائي'); END IF;
END $$;

-- =======================
-- ✅ التحقق
-- =======================
SELECT t.name AS "الأستاذ", c.name AS "الحلقة", c.group_name AS "الفوج"
FROM teachers t 
LEFT JOIN circles c ON c.teacher_id = t.id
WHERE t.name IN ('فوزي قاوجي','امين اطرش','احمد فتوح','احمد اعمه','يحيى شعيب','عبد الرحمن شعيب','منير قطاع','سعيد حياني','عبد القادر قصاب','عبد القادر حياني','نور فيض الله','أحمد عزيزي')
ORDER BY t.name;
