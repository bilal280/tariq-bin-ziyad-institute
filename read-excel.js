import XLSX from 'xlsx';

// قراءة الملف
const workbook = XLSX.readFile('الفرز المسائي (1).xlsx');

// الحصول على أسماء الأوراق
console.log('أسماء الأوراق:');
console.log(workbook.SheetNames);
console.log('\n-------------------\n');

// قراءة أول ورقة
const firstSheet = workbook.Sheets[workbook.SheetNames[0]];
const data = XLSX.utils.sheet_to_json(firstSheet, { header: 1 });

// طباعة أول 30 صف
console.log('محتوى الملف (أول 30 صف):');
data.slice(0, 30).forEach((row, index) => {
  console.log(`صف ${index + 1}:`, JSON.stringify(row, null, 2));
});

// محاولة قراءة كـ JSON مع العناوين
console.log('\n\n--- البيانات كجدول ---\n');
const jsonData = XLSX.utils.sheet_to_json(firstSheet);
console.log('عدد الصفوف:', jsonData.length);
if (jsonData.length > 0) {
  console.log('العناوين:', Object.keys(jsonData[0]));
  console.log('\nأول 5 صفوف:');
  jsonData.slice(0, 5).forEach((row, i) => {
    console.log(`\nصف ${i + 1}:`, JSON.stringify(row, null, 2));
  });
}
