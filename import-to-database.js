import { createClient } from '@supabase/supabase-js';
import fs from 'fs';

// قراءة البيانات المستخرجة
const extractedData = JSON.parse(fs.readFileSync('extracted-data.json', 'utf-8'));

// إعداد Supabase
const supabaseUrl = 'https://ydtydjysmxiggcjyufkt.supabase.co';
const supabaseKey = 'sb_publishable_KtcbmmRNfcymOX3UvicQfg_soSm4NMl';

const supabase = createClient(supabaseUrl, supabaseKey);

console.log('🚀 بدء عملية الاستيراد...\n');

const results = {
  circles: { success: 0, failed: 0, errors: [] },
  teachers: { success: 0, failed: 0, errors: [] },
  students: { success: 0, failed: 0, errors: [] }
};

async function importData() {
  try {
    // الخطوة 1: إضافة الحلقات
    console.log('📍 الخطوة 1: إضافة الحلقات...');
    
    for (const circleName of extractedData.circles) {
      try {
        // التحقق إذا كانت الحلقة موجودة
        const { data: existing } = await supabase
          .from('circles')
          .select('id')
          .eq('name', circleName)
          .maybeSingle();
        
        if (existing) {
          console.log(`  ⏭️  الحلقة موجودة مسبقاً: ${circleName}`);
          results.circles.success++;
          continue;
        }
        
        // إضافة الحلقة
        const { error } = await supabase
          .from('circles')
          .insert([{ name: circleName, group: 'الفوج المسائي' }]);
        
        if (error) throw error;
        
        console.log(`  ✅ تمت إضافة الحلقة: ${circleName}`);
        results.circles.success++;
      } catch (err) {
        console.error(`  ❌ فشل إضافة الحلقة: ${circleName}`, err.message);
        results.circles.failed++;
        results.circles.errors.push({ circle: circleName, error: err.message });
      }
    }
    
    // الحصول على الحلقات مع IDs
    const { data: circlesData } = await supabase
      .from('circles')
      .select('id, name');
    
    const circleMap = {};
    circlesData.forEach(c => {
      circleMap[c.name] = c.id;
    });
    
    console.log(`\n📊 نتائج الحلقات: نجح ${results.circles.success}، فشل ${results.circles.failed}\n`);
    
    // الخطوة 2: إضافة الأساتذة
    console.log('👨‍🏫 الخطوة 2: إضافة الأساتذة...');
    
    for (const teacher of extractedData.teachers) {
      try {
        // التحقق إذا كان الأستاذ موجود
        const { data: existing } = await supabase
          .from('teachers')
          .select('id')
          .eq('name', teacher.name)
          .maybeSingle();
        
        if (existing) {
          console.log(`  ⏭️  الأستاذ موجود مسبقاً: ${teacher.name}`);
          results.teachers.success++;
          continue;
        }
        
        const circleId = circleMap[teacher.circle];
        
        // إضافة الأستاذ
        const { error } = await supabase
          .from('teachers')
          .insert([{
            name: teacher.name,
            username: teacher.name.replace(/\s+/g, '_').toLowerCase(),
            password: '123456', // كلمة مرور افتراضية
            circle_id: circleId || null
          }]);
        
        if (error) throw error;
        
        console.log(`  ✅ تمت إضافة الأستاذ: ${teacher.name} - ${teacher.circle}`);
        results.teachers.success++;
      } catch (err) {
        console.error(`  ❌ فشل إضافة الأستاذ: ${teacher.name}`, err.message);
        results.teachers.failed++;
        results.teachers.errors.push({ teacher: teacher.name, error: err.message });
      }
    }
    
    console.log(`\n📊 نتائج الأساتذة: نجح ${results.teachers.success}، فشل ${results.teachers.failed}\n`);
    
    // الخطوة 3: إضافة الطلاب
    console.log('👨‍🎓 الخطوة 3: إضافة الطلاب...');
    
    let processed = 0;
    const total = extractedData.students.length;
    
    for (const student of extractedData.students) {
      processed++;
      
      try {
        // التحقق إذا كان الطالب موجود
        const { data: existing } = await supabase
          .from('students')
          .select('id')
          .eq('name', student.name)
          .maybeSingle();
        
        if (existing) {
          console.log(`  ⏭️  (${processed}/${total}) الطالب موجود مسبقاً: ${student.name}`);
          results.students.success++;
          continue;
        }
        
        const circleId = circleMap[student.circle];
        
        // تحديد المستوى
        let level = 'تلاوة';
        if (student.circle && student.circle.includes('تأسيس')) {
          level = 'تمهيدي';
        }
        
        // إضافة الطالب
        const { error } = await supabase
          .from('students')
          .insert([{
            name: student.name,
            circle_id: circleId || null,
            level: level,
            birth_year: null, // سنضيفها لاحقاً إذا توفرت
            school_schedule: student.type || null,
            notes: student.teacher ? `الأستاذ: ${student.teacher}` : null
          }]);
        
        if (error) throw error;
        
        if (processed % 10 === 0 || processed === total) {
          console.log(`  ✅ (${processed}/${total}) تمت إضافة: ${student.name}`);
        }
        
        results.students.success++;
      } catch (err) {
        console.error(`  ❌ (${processed}/${total}) فشل إضافة: ${student.name}`, err.message);
        results.students.failed++;
        results.students.errors.push({ student: student.name, error: err.message });
      }
      
      // تأخير بسيط لتجنب الضغط على قاعدة البيانات
      if (processed % 50 === 0) {
        await new Promise(resolve => setTimeout(resolve, 1000));
      }
    }
    
    console.log(`\n📊 نتائج الطلاب: نجح ${results.students.success}، فشل ${results.students.failed}\n`);
    
    // النتيجة النهائية
    console.log('\n' + '='.repeat(60));
    console.log('✨ اكتمل الاستيراد!');
    console.log('='.repeat(60));
    console.log(`\n📋 الملخص الكامل:`);
    console.log(`  الحلقات: ✅ ${results.circles.success} | ❌ ${results.circles.failed}`);
    console.log(`  الأساتذة: ✅ ${results.teachers.success} | ❌ ${results.teachers.failed}`);
    console.log(`  الطلاب: ✅ ${results.students.success} | ❌ ${results.students.failed}`);
    console.log(`\n  الإجمالي: ✅ ${results.circles.success + results.teachers.success + results.students.success}`);
    console.log(`            ❌ ${results.circles.failed + results.teachers.failed + results.students.failed}`);
    
    // حفظ الأخطاء إن وجدت
    if (results.circles.errors.length > 0 || results.teachers.errors.length > 0 || results.students.errors.length > 0) {
      fs.writeFileSync('import-errors.json', JSON.stringify(results, null, 2), 'utf-8');
      console.log('\n⚠️  تم حفظ الأخطاء في: import-errors.json');
    }
    
    console.log('\n' + '='.repeat(60) + '\n');
    
  } catch (error) {
    console.error('\n❌ خطأ عام في عملية الاستيراد:', error);
    process.exit(1);
  }
}

// تشغيل الاستيراد
importData().then(() => {
  console.log('✅ تم الانتهاء من جميع العمليات');
  process.exit(0);
}).catch(err => {
  console.error('❌ فشلت عملية الاستيراد:', err);
  process.exit(1);
});
