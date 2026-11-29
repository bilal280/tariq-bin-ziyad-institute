import fs from 'fs';

const extractedData = JSON.parse(fs.readFileSync('extracted-data.json', 'utf-8'));

const chunkSize = 50;
const studentChunks = [];

for (let i = 0; i < extractedData.students.length; i += chunkSize) {
  studentChunks.push(extractedData.students.slice(i, i + chunkSize));
}

studentChunks.forEach((chunk, chunkIndex) => {
  let studentsSQL = `-- استيراد الطلاب - الجزء ${chunkIndex + 1} من ${studentChunks.length}

`;

  chunk.forEach((student, index) => {
    const actualIndex = chunkIndex * chunkSize + index + 1;
    let level = 'تلاوة';
    if (student.circle && student.circle.includes('تأسيس')) {
      level = 'تمهيدي';
    }
    
    const circleName = student.circle.replace(/'/g, "''");
    const studentName = student.name.replace(/'/g, "''");
    
    studentsSQL += `-- ${actualIndex}. ${student.name}
INSERT INTO students (name, circle_id, level, age)
SELECT '${studentName}', id, '${level}', 15
FROM circles WHERE name = '${circleName}';

`;
  });

  studentsSQL += `-- للتحقق
SELECT COUNT(*) as added FROM students WHERE circle_id IN (SELECT id FROM circles WHERE group_name = 'الفوج المسائي');
`;

  fs.writeFileSync(`STUDENTS-PART${chunkIndex + 1}.sql`, studentsSQL, 'utf-8');
  console.log(`✅ تم إنشاء: STUDENTS-PART${chunkIndex + 1}.sql (${chunk.length} طالب)`);
});

console.log('\n✅ تم! استخدم ملفات STUDENTS-PART1.sql حتى STUDENTS-PART6.sql');
