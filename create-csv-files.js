import fs from 'fs';

// قراءة البيانات المستخرجة
const extractedData = JSON.parse(fs.readFileSync('extracted-data.json', 'utf-8'));

// 1. إنشاء ملف CSV للحلقات
let circlesCSV = 'name,group\n';
extractedData.circles.forEach(circle => {
  circlesCSV += `"${circle}","الفوج المسائي"\n`;
});
fs.writeFileSync('circles-import.csv', circlesCSV, 'utf-8');
console.log('✅ تم إنشاء: circles-import.csv');

// 2. إنشاء ملف CSV للأساتذة
let teachersCSV = 'name,username,password,circle_name\n';
extractedData.teachers.forEach(teacher => {
  const username = teacher.name.replace(/\s+/g, '_').toLowerCase();
  teachersCSV += `"${teacher.name}","${username}","123456","${teacher.circle}"\n`;
});
fs.writeFileSync('teachers-import.csv', teachersCSV, 'utf-8');
console.log('✅ تم إنشاء: teachers-import.csv');

// 3. إنشاء ملف CSV للطلاب
let studentsCSV = 'name,circle_name,level,school_schedule,notes\n';
extractedData.students.forEach(student => {
  let level = 'تلاوة';
  if (student.circle && student.circle.includes('تأسيس')) {
    level = 'تمهيدي';
  }
  
  const notes = student.teacher ? `الأستاذ: ${student.teacher}` : '';
  const schedule = student.type || '';
  
  studentsCSV += `"${student.name}","${student.circle}","${level}","${schedule}","${notes}"\n`;
});
fs.writeFileSync('students-import.csv', studentsCSV, 'utf-8');
console.log('✅ تم إنشاء: students-import.csv');

console.log('\n📋 الملفات جاهزة:');
console.log('  1. circles-import.csv (12 حلقة)');
console.log('  2. teachers-import.csv (12 أستاذ)');
console.log('  3. students-import.csv (279 طالب)');
console.log('\n🎯 الآن انسخ محتوى كل ملف وألصقه في Supabase SQL Editor');
