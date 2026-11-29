import fs from 'fs';

const files = [
  '0-verify-before-import.sql',
  '9-verify-after-import.sql'
];

files.forEach(file => {
  if (fs.existsSync(file)) {
    let content = fs.readFileSync(file, 'utf-8');
    content = content.replace(/"group"/g, 'group_name');
    content = content.replace(/WHERE group =/g, 'WHERE group_name =');
    fs.writeFileSync(file, content, 'utf-8');
    console.log(`✅ تم إصلاح: ${file}`);
  }
});

console.log('\n✅ تم إصلاح جميع الملفات!');
