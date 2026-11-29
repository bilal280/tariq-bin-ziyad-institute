/**
 * ثوابت وبيانات المواد الشرعية
 * جميع البيانات ثابتة في الكود (لا توجد جداول في قاعدة البيانات)
 */

// علامة النجاح للمواد الشرعية
export const SHARIA_PASS_MARK = 90;

// مراحل القرآن
export interface QuranStage {
  id: number;
  name: string;
  requiresSharia: boolean; // هل تتطلب مواد شرعية؟
  requiredGroupId?: number; // رقم المجموعة المطلوبة
}

export const QURAN_STAGES: QuranStage[] = [
  { 
    id: 1, 
    name: 'التمهيد', 
    requiresSharia: false // التمهيد لا يتطلب مواد شرعية
  },
  { 
    id: 2, 
    name: '1-5', 
    requiresSharia: true,
    requiredGroupId: 1 // يتطلب إنهاء المجموعة الأولى
  },
  { 
    id: 3, 
    name: '1-10', 
    requiresSharia: true,
    requiredGroupId: 2 // يتطلب إنهاء المجموعة الثانية
  },
  { 
    id: 4, 
    name: '1-20', 
    requiresSharia: true,
    requiredGroupId: 3 // يتطلب إنهاء المجموعة الثالثة
  },
  { 
    id: 5, 
    name: '1-30', 
    requiresSharia: true,
    requiredGroupId: 4 // يتطلب إنهاء المجموعة الرابعة
  }
];

// المادة الشرعية
export interface ShariaSubject {
  id: string; // معرف فريد (hadith-1, fiqh-2, etc.)
  name: string; // اسم المادة
  curriculum: string; // المقرر
  displayName: string; // الاسم الكامل للعرض
}

// مجموعة المواد الشرعية
export interface ShariaGroup {
  id: number;
  name: string;
  requiredBeforeStage: string; // اسم المرحلة المطلوبة قبلها
  subjects: ShariaSubject[];
}

export const SHARIA_GROUPS: ShariaGroup[] = [
  {
    id: 1,
    name: 'المجموعة الأولى',
    requiredBeforeStage: '1-5',
    subjects: [
      { 
        id: 'hadith-1', 
        name: 'حديث', 
        curriculum: 'مختارات مرحلة ١',
        displayName: 'حديث - مختارات مرحلة ١'
      },
      { 
        id: 'fiqh-1', 
        name: 'فقه', 
        curriculum: 'ورقة الوضوء والصلاة',
        displayName: 'فقه - ورقة الوضوء والصلاة'
      },
      { 
        id: 'adab-1', 
        name: 'آداب', 
        curriculum: 'أول خمسة آداب من المرحلة الثانية',
        displayName: 'آداب - أول خمسة آداب من المرحلة الثانية'
      }
    ]
  },
  {
    id: 2,
    name: 'المجموعة الثانية',
    requiredBeforeStage: '1-10',
    subjects: [
      { 
        id: 'hadith-2', 
        name: 'حديث', 
        curriculum: 'مختارات مرحلة ٢',
        displayName: 'حديث - مختارات مرحلة ٢'
      },
      { 
        id: 'fiqh-2', 
        name: 'فقه', 
        curriculum: 'كتاب المرحلة الثانية',
        displayName: 'فقه - كتاب المرحلة الثانية'
      },
      { 
        id: 'adab-2', 
        name: 'آداب', 
        curriculum: 'من الأدب السادس إلى آخر الآداب',
        displayName: 'آداب - من الأدب السادس إلى آخر الآداب'
      }
    ]
  },
  {
    id: 3,
    name: 'المجموعة الثالثة',
    requiredBeforeStage: '1-20',
    subjects: [
      { 
        id: 'hadith-3', 
        name: 'حديث', 
        curriculum: 'مختارات مرحلة ٣',
        displayName: 'حديث - مختارات مرحلة ٣'
      },
      { 
        id: 'fiqh-3', 
        name: 'فقه', 
        curriculum: 'كتاب المرحلة الثالثة',
        displayName: 'فقه - كتاب المرحلة الثالثة'
      },
      { 
        id: 'seerah-2', 
        name: 'سيرة نبوية', 
        curriculum: 'المرحلة الثانية',
        displayName: 'سيرة نبوية - المرحلة الثانية'
      }
    ]
  },
  {
    id: 4,
    name: 'المجموعة الرابعة',
    requiredBeforeStage: '1-30',
    subjects: [
      { 
        id: 'hadith-4', 
        name: 'حديث', 
        curriculum: 'مختارات مرحلة ٤',
        displayName: 'حديث - مختارات مرحلة ٤'
      },
      { 
        id: 'fiqh-4', 
        name: 'فقه', 
        curriculum: 'الميسر من الأول حتى ص٥٥',
        displayName: 'فقه - الميسر من الأول حتى ص٥٥'
      },
      { 
        id: 'seerah-3', 
        name: 'سيرة نبوية', 
        curriculum: 'المرحلة الثالثة',
        displayName: 'سيرة نبوية - المرحلة الثالثة'
      }
    ]
  },
  {
    id: 5,
    name: 'المجموعة الخامسة',
    requiredBeforeStage: 'بعد 1-30',
    subjects: [
      { 
        id: 'hadith-5', 
        name: 'حديث', 
        curriculum: 'الأربعون النووية',
        displayName: 'حديث - الأربعون النووية'
      },
      { 
        id: 'fiqh-5', 
        name: 'فقه', 
        curriculum: 'الميسر من ص٥٥ حتى ص١٠٢',
        displayName: 'فقه - الميسر من ص٥٥ حتى ص١٠٢'
      },
      { 
        id: 'akhlaq-1', 
        name: 'أخلاق', 
        curriculum: 'الحل الحسان من أول الكتاب حتى ص٥٥',
        displayName: 'أخلاق - الحل الحسان من أول الكتاب حتى ص٥٥'
      }
    ]
  }
];

// دالة مساعدة: الحصول على مادة شرعية بمعرفها
export function getShariaSubject(subjectId: string): ShariaSubject | null {
  for (const group of SHARIA_GROUPS) {
    const subject = group.subjects.find(s => s.id === subjectId);
    if (subject) return subject;
  }
  return null;
}

// دالة مساعدة: الحصول على مجموعة بمعرفها
export function getShariaGroup(groupId: number): ShariaGroup | null {
  return SHARIA_GROUPS.find(g => g.id === groupId) || null;
}

// دالة مساعدة: الحصول على جميع المواد (قائمة مسطحة)
export function getAllShariaSubjects(): ShariaSubject[] {
  return SHARIA_GROUPS.flatMap(group => group.subjects);
}

// دالة مساعدة: حساب التقدير من العلامة
export function calculateShariaGrade(score: number): string {
  if (score >= SHARIA_PASS_MARK) return 'ناجح';
  return 'راسب';
}
