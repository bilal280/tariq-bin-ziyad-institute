import XLSX from 'xlsx';
import fs from 'fs';

const workbook = XLSX.readFile('الفرز المسائي (1).xlsx');

const allData = {
  teachers: [],
  circles: [],
  students: [],
  relationships: []
};

// معالجة كل ورقة
workbook.SheetNames.forEach((sheetName, index) => {
  console.log(`\n=== معالجة: ${sheetName} ===`);
  
  const sheet = workbook.Sheets[sheetName];
  const data = XLSX.utils.sheet_to_json(sheet, { header: 1 });
  
  // إذا كانت ورقة "ملخص الحلقات" - استخراج الأساتذة والحلقات
  if (sheetName === 'ملخص الحلقات' || index === 0) {
    data.forEach((row, i) => {
      if (row[0] === '#' || !row[0] || typeof row[0] !== 'number') return;
      
      const teacher = {
        name: row[1],
        studentCount: row[2],
        circle: row[3]
      };
      
      allData.teachers.push(teacher);
      
      if (teacher.circle && !allData.circles.includes(teacher.circle)) {
        allData.circles.push(teacher.circle);
      }
    });
  } else {
    // معالجة ورقة الطلاب
    let circleName = sheetName;
    let teacherName = null;
    
    // محاولة استخراج اسم الأستاذ من أول صف
    if (data[0] && data[0][0]) {
      const firstRow = data[0][0].toString();
      if (firstRow.includes('الأستاذ')) {
        const match = firstRow.match(/الأستاذ\s+(.+?)$/);
        if (match) teacherName = match[1].trim();
      }
    }
    
    data.forEach((row, i) => {
      if (i < 2) return; // تخطي العناوين
      if (!row || row.length === 0) return;
      if (!row[0] || row[0] === '' || row[0] === '#') return;
      
      const student = {
        name: row[0],
        level: row[1] || circleName,
        type: row[2],
        class: row[3],
        phone: row[4] || null,
        circle: circleName,
        teacher: teacherName
      };
      
      if (student.name && student.name.toString().trim() !== '') {
        allData.students.push(student);
      }
    });
  }
});

// إحصائيات
console.log('\n\n======= الإحصائيات =======');
console.log('عدد الأساتذة:', allData.teachers.length);
console.log('عدد الحلقات:', allData.circles.length);
console.log('عدد الطلاب:', allData.students.length);

console.log('\n=== الأساتذة ===');
allData.teachers.forEach((t, i) => {
  console.log(`${i+1}. ${t.name} - ${t.circle} (${t.studentCount} طالب)`);
});

console.log('\n=== الحلقات ===');
allData.circles.forEach((c, i) => {
  const studentsCount = allData.students.filter(s => s.circle === c).length;
  console.log(`${i+1}. ${c} (${studentsCount} طالب)`);
});

console.log('\n=== عينة من الطلاب (أول 20) ===');
allData.students.slice(0, 20).forEach((s, i) => {
  console.log(`${i+1}. ${s.name} - ${s.circle}`);
});

// حفظ البيانات
fs.writeFileSync('extracted-data.json', JSON.stringify(allData, null, 2), 'utf-8');
console.log('\n✅ تم حفظ البيانات الكاملة في: extracted-data.json');
