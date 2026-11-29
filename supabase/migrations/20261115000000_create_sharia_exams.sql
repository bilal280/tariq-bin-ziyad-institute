-- إنشاء جدول اختبارات المواد الشرعية
-- نفس نمط student_exams لكن للمواد الشرعية

CREATE TABLE IF NOT EXISTS public.student_sharia_exams (
  id uuid NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  student_id uuid NOT NULL REFERENCES public.students(id) ON DELETE CASCADE,
  circle_id uuid NOT NULL REFERENCES public.circles(id) ON DELETE CASCADE,
  
  -- معرف المادة (ثابت في الكود): 'hadith-1', 'fiqh-2', 'adab-1', etc.
  subject_id text NOT NULL,
  
  -- حالة الاختبار (نفس نظام اختبار القرآن)
  exam_status text NOT NULL DEFAULT 'completed' CHECK (exam_status IN ('queued', 'in_progress', 'completed')),
  
  -- رقم المحاولة (احتفظ بكل المحاولات)
  attempt_number integer NOT NULL CHECK (attempt_number >= 1),
  
  -- النتيجة
  score numeric CHECK (score >= 0 AND score <= 100),
  grade text, -- 'ناجح', 'راسب'
  notes text,
  
  -- التواريخ والمسؤولين
  exam_date date NOT NULL DEFAULT CURRENT_DATE,
  teacher_name text, -- اسم الأستاذ الذي أرسل الطالب
  lab_examiner_id uuid REFERENCES public.lab_examiners(id) ON DELETE SET NULL,
  lab_examiner_name text, -- اسم المختبِر الذي سجل النتيجة
  
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  
  -- منع تكرار نفس المحاولة لنفس الطالب ونفس المادة
  UNIQUE(student_id, subject_id, attempt_number)
);

-- تفعيل RLS
ALTER TABLE public.student_sharia_exams ENABLE ROW LEVEL SECURITY;

-- سياسة السماح بكل العمليات (نفس نمط student_exams)
CREATE POLICY "Allow all operations on student_sharia_exams"
ON public.student_sharia_exams
FOR ALL
USING (true);

-- إضافة trigger لتحديث updated_at
CREATE TRIGGER update_student_sharia_exams_updated_at
BEFORE UPDATE ON public.student_sharia_exams
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at_column();

-- إضافة indexes لتحسين الأداء
CREATE INDEX idx_student_sharia_exams_student_id ON public.student_sharia_exams(student_id);
CREATE INDEX idx_student_sharia_exams_circle_id ON public.student_sharia_exams(circle_id);
CREATE INDEX idx_student_sharia_exams_subject_id ON public.student_sharia_exams(subject_id);
CREATE INDEX idx_student_sharia_exams_status ON public.student_sharia_exams(exam_status);
CREATE INDEX idx_student_sharia_exams_queue 
  ON public.student_sharia_exams(created_at)
  WHERE exam_status IN ('queued', 'in_progress');

-- منع وجود أكثر من اختبار مفتوح لنفس الطالب في نفس الوقت
CREATE UNIQUE INDEX idx_student_sharia_exams_one_active_per_student
  ON public.student_sharia_exams(student_id)
  WHERE exam_status IN ('queued', 'in_progress');

-- تعليق توضيحي
COMMENT ON TABLE public.student_sharia_exams IS 'جدول اختبارات المواد الشرعية - يتبع نفس آلية اختبارات القرآن (إرسال من الأستاذ، تسجيل من المختبِر)';
COMMENT ON COLUMN public.student_sharia_exams.subject_id IS 'معرف المادة الثابت في الكود (مثل: hadith-1, fiqh-2, adab-1)';
COMMENT ON COLUMN public.student_sharia_exams.exam_status IS 'حالة الاختبار: queued (بالانتظار)، in_progress (جاري)، completed (مكتمل)';
COMMENT ON COLUMN public.student_sharia_exams.attempt_number IS 'رقم المحاولة - يُحتفظ بكل المحاولات';
