import fs from 'fs';

const extractedData = JSON.parse(fs.readFileSync('extracted-data.json', 'utf-8'));

console.log('📝 إنشاء سكريبتات SQL...\n');

// 2. سكريبت الأساتذة
let teachersSQL = `-- استيراد الأساتذة - الفوج المسائي
-- قم بنسخ هذا الكود كاملاً ولصقه في SQL Editor في Supabase
-- تأكد من تشغيل سكريبت الحلقات أولاً!

`;

extractedData.teachers.forEach((teacher, index) => {
  const username = teacher.name.replace(/\s+/g, '_').toLowerCase();
  const circleName = teacher.circle.replace(/'/g, "''"); // escape single quotes
  
  teachersSQL += `
-- ${index + 1}. ${teacher.name}
INSERT INTO teachers (name, username, password, circle_id)
SELECT 
  '${teacher.name}',
  '${username}',
  '123456',
  id
FROM circles 
WHERE name = '${circleName}'
ON CONFLICT (username) DO NOTHING;
`;
});

teachersSQL += `\n-- للتحقق من النتيجة
SELECT t.id, t.name, t.username, c.name as circle_name 
FROM teachers t 
LEFT JOIN circles c ON t.circle_id = c.id 
WHERE c.group = 'الفوج المسائي' 
ORDER BY t.name;
`;

fs.writeFileSync('2-import-teachers.sql', teachersSQL, 'utf-8');
console.log('✅ تم إنشاء: 2-import-teachers.sql');

// 3. سكريبت الطلاب (مقسم إلى أجزاء)
const chunkSize = 50;
const studentChunks = [];

for (let i = 0; i < extractedData.students.length; i += chunkSize) {
  studentChunks.push(extractedData.students.slice(i, i + chunkSize));
}

studentChunks.forEach((chunk, chunkIndex) => {
  let studentsSQL = `-- استيراد الطلاب - الجزء ${chunkIndex + 1} من ${studentChunks.length}
-- قم بنسخ هذا الكود كاملاً ولصقه في SQL Editor في Supabase
-- تأكد من تشغيل سكريبت الحلقات والأساتذة أولاً!

`;

  chunk.forEach((student, index) => {
    const actualIndex = chunkIndex * chunkSize + index + 1;
    let level = 'تلاوة';
    if (student.circle && student.circle.includes('تأسيس')) {
      level = 'تمهيدي';
    }
    
    const circleName = student.circle.replace(/'/g, "''");
    const studentName = student.name.replace(/'/g, "''");
    const notes = student.teacher ? `الأستاذ: ${student.teacher}` : '';
    const schedule = student.type || '';
    
    studentsSQL += `
-- ${actualIndex}. ${student.name}
INSERT INTO students (name, circle_id, level, school_schedule, notes)
SELECT 
  '${studentName}',
  id,
  '${level}',
  ${schedule ? `'${schedule}'` : 'NULL'},
  ${notes ? `'${notes}'` : 'NULL'}
FROM circles 
WHERE name = '${circleName}';
`;
  });

  studentsSQL += `\n-- للتحقق من عدد الطلاب المضافين في هذا الجزء
SELECT COUNT(*) as total_added FROM students WHERE circle_id IN (
  SELECT id FROM circles WHERE "group" = 'الفوج المسائي'
);
`;

  fs.writeFileSync(`3-import-students-part${chunkIndex + 1}.sql`, studentsSQL, 'utf-8');
  console.log(`✅ تم إنشاء: 3-import-students-part${chunkIndex + 1}.sql (${chunk.length} طالب)`);
});

console.log('\n' + '='.repeat(60));
console.log('✨ تم إنشاء جميع ملفات SQL!');
console.log('='.repeat(60));
console.log('\n📋 خطوات الاستيراد:');
console.log('  1. افتح Supabase Dashboard');
console.log('  2. اذهب إلى SQL Editor');
console.log('  3. انسخ والصق محتوى الملفات بالترتيب:');
console.log('     ✓ 1-import-circles.sql');
console.log('     ✓ 2-import-teachers.sql');
studentChunks.forEach((_, i) => {
  console.log(`     ✓ 3-import-students-part${i + 1}.sql`);
});
console.log('  4. اضغط RUN بعد لصق كل ملف');
console.log('\n💡 ملاحظة: كلمة مرور جميع الأساتذة: 123456');
console.log('');
