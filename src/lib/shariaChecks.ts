/**
 * دوال التحقق من متطلبات المواد الشرعية
 */

import { supabase } from "@/integrations/supabase/client";
import { 
  QURAN_STAGES, 
  SHARIA_GROUPS, 
  SHARIA_PASS_MARK,
  type ShariaSubject 
} from "./shariaConstants";

export interface CanTakeQuranStageResult {
  allowed: boolean;
  missingSubjects: ShariaSubject[];
  requiredGroup: number | null;
}

/**
 * التحقق من إمكانية دخول الطالب لاختبار مرحلة قرآن معينة
 * يتحقق من إنجاز جميع المواد الشرعية المطلوبة للمرحلة
 * 
 * @param studentId - معرف الطالب
 * @param stageName - اسم المرحلة ('التمهيد', '1-5', '1-10', '1-20', '1-30')
 * @param studentLevel - مستوى الطالب ('تلاوة', 'حافظ', 'تمهيدي')
 * @returns نتيجة التحقق مع قائمة المواد الناقصة
 */
export async function canTakeQuranStage(
  studentId: string,
  stageName: string,
  studentLevel: string
): Promise<CanTakeQuranStageResult> {
  // الحفاظ والتمهيدي لا يتطلبون مواد شرعية
  if (studentLevel !== 'تلاوة') {
    return {
      allowed: true,
      missingSubjects: [],
      requiredGroup: null
    };
  }

  // البحث عن المرحلة المطلوبة
  const stage = QURAN_STAGES.find(s => s.name === stageName);
  
  // إذا لم نجد المرحلة أو المرحلة لا تتطلب مواد شرعية
  if (!stage || !stage.requiresSharia || !stage.requiredGroupId) {
    return {
      allowed: true,
      missingSubjects: [],
      requiredGroup: null
    };
  }

  // الحصول على المجموعة المطلوبة
  const requiredGroup = SHARIA_GROUPS.find(g => g.id === stage.requiredGroupId);
  
  if (!requiredGroup) {
    return {
      allowed: true,
      missingSubjects: [],
      requiredGroup: null
    };
  }

  // جلب نتائج الطالب في المواد الشرعية
  const { data: results, error } = await supabase
    .from('student_sharia_exams')
    .select('subject_id, score, exam_status')
    .eq('student_id', studentId)
    .eq('exam_status', 'completed') // فقط الاختبارات المكتملة
    .order('created_at', { ascending: false }); // الأحدث أولاً

  if (error) {
    console.error('Error fetching sharia exam results:', error);
    // في حالة الخطأ، نمنع الوصول للأمان
    return {
      allowed: false,
      missingSubjects: requiredGroup.subjects,
      requiredGroup: requiredGroup.id
    };
  }

  // التحقق من نجاح الطالب في كل مادة من المجموعة المطلوبة
  const missingSubjects: ShariaSubject[] = [];

  for (const subject of requiredGroup.subjects) {
    // البحث عن آخر نتيجة لهذه المادة
    const latestResult = results?.find(r => r.subject_id === subject.id);
    
    // إذا لم يجتاز الطالب هذه المادة، أضفها للقائمة الناقصة
    if (!latestResult || (latestResult.score ?? 0) < SHARIA_PASS_MARK) {
      missingSubjects.push(subject);
    }
  }

  return {
    allowed: missingSubjects.length === 0,
    missingSubjects,
    requiredGroup: requiredGroup.id
  };
}

/**
 * الحصول على حالة إنجاز الطالب لمجموعة معينة
 * يعرض حالة كل مادة (ناجح/راسب/لم يختبر)
 */
export interface SubjectStatus {
  subject: ShariaSubject;
  status: 'passed' | 'failed' | 'not_taken';
  latestScore: number | null;
  attemptCount: number;
}

export async function getStudentGroupStatus(
  studentId: string,
  groupId: number
): Promise<SubjectStatus[]> {
  const group = SHARIA_GROUPS.find(g => g.id === groupId);
  
  if (!group) return [];

  // جلب جميع نتائج الطالب في مواد هذه المجموعة
  const subjectIds = group.subjects.map(s => s.id);
  
  const { data: results, error } = await supabase
    .from('student_sharia_exams')
    .select('subject_id, score, exam_status')
    .eq('student_id', studentId)
    .eq('exam_status', 'completed')
    .in('subject_id', subjectIds)
    .order('created_at', { ascending: false });

  if (error) {
    console.error('Error fetching group status:', error);
    return group.subjects.map(subject => ({
      subject,
      status: 'not_taken',
      latestScore: null,
      attemptCount: 0
    }));
  }

  return group.subjects.map(subject => {
    const subjectResults = results?.filter(r => r.subject_id === subject.id) || [];
    const latestResult = subjectResults[0];
    const latestScore = latestResult?.score ?? null;
    
    let status: 'passed' | 'failed' | 'not_taken' = 'not_taken';
    
    if (latestResult) {
      status = (latestScore ?? 0) >= SHARIA_PASS_MARK ? 'passed' : 'failed';
    }

    return {
      subject,
      status,
      latestScore,
      attemptCount: subjectResults.length
    };
  });
}
