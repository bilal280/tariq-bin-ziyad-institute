-- تطبيق يدوي لجدول اختبارات المواد الشرعية
-- نفّذ هذا الملف في SQL Editor في Supabase Dashboard

CREATE TABLE IF NOT EXISTS public.student_sharia_exams (
  id uuid NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  student_id uuid NOT NULL REFERENCES public.students(id) ON DELETE CASCADE,
  circle_id uuid NOT NULL REFERENCES public.circles(id) ON DELETE CASCADE,
  
  subject_id text NOT NULL,
  exam_status text NOT NULL DEFAULT 'completed' CHECK (exam_status IN ('queued', 'in_progress', 'completed')),
  attempt_number integer NOT NULL CHECK (attempt_number >= 1),
  
  score numeric CHECK (score >= 0 AND score <= 100),
  grade text,
  notes text,
  
  exam_date date NOT NULL DEFAULT CURRENT_DATE,
  teacher_name text,
  lab_examiner_id uuid REFERENCES public.lab_examiners(id) ON DELETE SET NULL,
  lab_examiner_name text,
  
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  
  UNIQUE(student_id, subject_id, attempt_number)
);

ALTER TABLE public.student_sharia_exams ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow all operations on student_sharia_exams"
ON public.student_sharia_exams
FOR ALL
USING (true);

CREATE TRIGGER update_student_sharia_exams_updated_at
BEFORE UPDATE ON public.student_sharia_exams
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at_column();

CREATE INDEX idx_student_sharia_exams_student_id ON public.student_sharia_exams(student_id);
CREATE INDEX idx_student_sharia_exams_circle_id ON public.student_sharia_exams(circle_id);
CREATE INDEX idx_student_sharia_exams_subject_id ON public.student_sharia_exams(subject_id);
CREATE INDEX idx_student_sharia_exams_status ON public.student_sharia_exams(exam_status);

CREATE INDEX idx_student_sharia_exams_queue 
  ON public.student_sharia_exams(created_at)
  WHERE exam_status IN ('queued', 'in_progress');

CREATE UNIQUE INDEX idx_student_sharia_exams_one_active_per_student
  ON public.student_sharia_exams(student_id)
  WHERE exam_status IN ('queued', 'in_progress');
