import XLSX from 'xlsx';
import fs from 'fs';

const workbook = XLSX.readFile('الفرز المسائي (1).xlsx');

console.log('عدد الأوراق:', workbook.SheetNames.length);
console.log('أسماء الأوراق:', workbook.SheetNames);

// قراءة كل ورقة
workbook.SheetNames.forEach((sheetName, index) => {
  console.log(`\n\n========= ورقة ${index + 1}: ${sheetName} =========`);
  
  const sheet = workbook.Sheets[sheetName];
  const data = XLSX.utils.sheet_to_json(sheet, { header: 1 });
  
  console.log('عدد الصفوف:', data.length);
  console.log('\nأول 50 صف:');
  
  data.slice(0, 50).forEach((row, i) => {
    if (row && row.length > 0) {
      console.log(`صف ${i + 1}:`, row);
    }
  });
});
