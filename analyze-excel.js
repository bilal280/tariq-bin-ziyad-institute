import XLSX from 'xlsx';
import fs from 'fs';

const workbook = XLSX.readFile('الفرز المسائي (1).xlsx');
const firstSheet = workbook.Sheets[workbook.SheetNames[0]];
const data = XLSX.utils.sheet_to_json(firstSheet, { header: 1 });

console.log('=== تحليل البيانات ===\n');
console.log('عدد الصفوف الكلي:', data.length);

// استخراج الحلقات والأساتذة
const circles = [];
const teachers = {};
const students = [];

let currentCircle = null;
let currentTeacher = null;

data.forEach((row, index) => {
  if (!row || row.length === 0) return;
  
  // إذا كان الصف يحتوي على "توزيع الحلقات" - تخطي
  if (row[0] && row[0].toString().includes('توزيع الحلقات')) {
    console.log(`\nوجدت عنوان رئيسي في صف ${index + 1}:`, row[0]);
    return;
  }
  
  // إذا كان الصف عناوين الجدول
  if (row[0] === '#' || row[0] === 'م' || row[0] === 'الرقم') {
    console.log(`\nوجدت عناوين جدول في صف ${index + 1}`);
    return;
  }
  
  // إذا كان رقم (طالب)
  if (typeof row[0] === 'number' && row[1]) {
    const student = {
      number: row[0],
      name: row[1],
      studentCount: row[2],
      circle: row[3],
      teacher: null
    };
    students.push(student);
  }
});

console.log('\n=== النتائج ===');
console.log('عدد الطلاب:', students.length);

// استخراج الحلقات الفريدة
const uniqueCircles = [...new Set(students.map(s => s.circle).filter(Boolean))];
console.log('\nالحلقات الموجودة:');
uniqueCircles.forEach((circle, i) => {
  const count = students.filter(s => s.circle === circle).length;
  console.log(`${i + 1}. ${circle} (${count} طالب)`);
});

// حفظ البيانات في ملف JSON
const output = {
  students: students,
  circles: uniqueCircles,
  summary: {
    totalStudents: students.length,
    totalCircles: uniqueCircles.length
  }
};

fs.writeFileSync('parsed-data.json', JSON.stringify(output, null, 2), 'utf-8');
console.log('\n✅ تم حفظ البيانات في ملف parsed-data.json');

// عرض أول 10 طلاب
console.log('\n=== أول 10 طلاب ===');
students.slice(0, 10).forEach(s => {
  console.log(`${s.number}. ${s.name} - ${s.circle}`);
});
