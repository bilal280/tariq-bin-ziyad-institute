import { useState, useEffect } from "react";
import AdminNavbar from "@/components/AdminNavbar";
import ProtectedAdminRoute from "@/components/ProtectedAdminRoute";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { Input } from "@/components/ui/input";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Button } from "@/components/ui/button";
import { supabase } from "@/integrations/supabase/client";
import { useToast } from "@/hooks/use-toast";
import { BookMarked, Download, Search } from "lucide-react";
import { getShariaSubject, SHARIA_GROUPS } from "@/lib/shariaConstants";
import * as XLSX from 'xlsx';

interface ShariaExamRecord {
  id: string;
  student_id: string;
  subject_id: string;
  attempt_number: number;
  score: number | null;
  grade: string | null;
  exam_date: string;
  teacher_name: string | null;
  lab_examiner_name: string | null;
  notes: string | null;
  exam_status: string;
  students?: {
    name: string;
    student_number: number;
    level: string;
    circles?: {
      name: string;
    } | null;
  } | null;
}

const AdminShariaExamRecords = () => {
  const [records, setRecords] = useState<ShariaExamRecord[]>([]);
  const [filteredRecords, setFilteredRecords] = useState<ShariaExamRecord[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState("");
  const [filterSubject, setFilterSubject] = useState("all");
  const [filterStatus, setFilterStatus] = useState("all");
  const { toast } = useToast();

  useEffect(() => {
    fetchRecords();
  }, []);

  useEffect(() => {
    applyFilters();
  }, [records, searchQuery, filterSubject, filterStatus]);

  const fetchRecords = async () => {
    setLoading(true);
    try {
      const { data, error } = await supabase
        .from('student_sharia_exams')
        .select(`
          *,
          students!inner (
            name,
            student_number,
            level,
            circles (name)
          )
        `)
        .order('exam_date', { ascending: false });

      if (error) throw error;
      setRecords((data || []) as ShariaExamRecord[]);
    } catch (error) {
      console.error('Error fetching records:', error);
      toast({
        title: "خطأ",
        description: "فشل في تحميل السجلات",
        variant: "destructive",
      });
    } finally {
      setLoading(false);
    }
  };

  const applyFilters = () => {
    let filtered = [...records];

    // فلترة حسب البحث
    if (searchQuery) {
      filtered = filtered.filter(record =>
        record.students?.name?.toLowerCase().includes(searchQuery.toLowerCase()) ||
        record.students?.student_number?.toString().includes(searchQuery)
      );
    }

    // فلترة حسب المادة
    if (filterSubject !== "all") {
      filtered = filtered.filter(record => record.subject_id === filterSubject);
    }

    // فلترة حسب الحالة
    if (filterStatus !== "all") {
      if (filterStatus === "completed") {
        filtered = filtered.filter(record => record.exam_status === "completed");
      } else if (filterStatus === "pending") {
        filtered = filtered.filter(record => record.exam_status !== "completed");
      } else if (filterStatus === "passed") {
        filtered = filtered.filter(record => record.grade === "ناجح");
      } else if (filterStatus === "failed") {
        filtered = filtered.filter(record => record.grade === "راسب");
      }
    }

    setFilteredRecords(filtered);
  };

  const exportToExcel = () => {
    const exportData = filteredRecords.map(record => {
      const subjectInfo = getShariaSubject(record.subject_id);
      return {
        'رقم الطالب': record.students?.student_number,
        'اسم الطالب': record.students?.name,
        'الحلقة': record.students?.circles?.name,
        'المادة': subjectInfo?.displayName,
        'رقم المحاولة': record.attempt_number,
        'العلامة': record.score,
        'التقدير': record.grade,
        'التاريخ': record.exam_date,
        'الأستاذ': record.teacher_name,
        'المختبر': record.lab_examiner_name,
        'الحالة': record.exam_status === 'completed' ? 'مكتمل' : 'قيد الانتظار',
        'ملاحظات': record.notes
      };
    });

    const ws = XLSX.utils.json_to_sheet(exportData);
    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, "سجلات المواد الشرعية");
    XLSX.writeFile(wb, `سجلات_المواد_الشرعية_${new Date().toISOString().split('T')[0]}.xlsx`);

    toast({
      title: "تم التصدير",
      description: "تم تصدير السجلات إلى ملف Excel",
    });
  };

  return (
    <ProtectedAdminRoute>
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50" dir="rtl">
        <AdminNavbar />
        <div className="container mx-auto p-4">
          <Card>
            <CardHeader className="bg-blue-600 text-white pb-4">
              <div className="flex justify-between items-center flex-wrap gap-4">
                <CardTitle className="text-2xl flex items-center gap-2">
                  <BookMarked className="h-6 w-6" />
                  سجلات اختبارات المواد الشرعية
                </CardTitle>
                <Button
                  onClick={exportToExcel}
                  variant="outline"
                  className="bg-white/20 border-white/40 text-white hover:bg-white/30 hover:text-white"
                >
                  <Download className="ml-2 h-4 w-4" />
                  تصدير إلى Excel
                </Button>
              </div>
            </CardHeader>
            <CardContent className="p-6">
              {/* الفلاتر */}
              <div className="flex flex-wrap gap-4 mb-6">
                <div className="flex-1 min-w-[200px]">
                  <div className="relative">
                    <Search className="absolute right-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
                    <Input
                      placeholder="🔍 البحث عن طالب..."
                      value={searchQuery}
                      onChange={(e) => setSearchQuery(e.target.value)}
                      className="pr-10"
                    />
                  </div>
                </div>
                <Select value={filterSubject} onValueChange={setFilterSubject}>
                  <SelectTrigger className="w-[250px]">
                    <SelectValue placeholder="فلترة حسب المادة" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="all">جميع المواد</SelectItem>
                    {SHARIA_GROUPS.map(group => (
                      <optgroup key={group.id} label={group.name}>
                        {group.subjects.map(subject => (
                          <SelectItem key={subject.id} value={subject.id}>
                            {subject.displayName}
                          </SelectItem>
                        ))}
                      </optgroup>
                    ))}
                  </SelectContent>
                </Select>
                <Select value={filterStatus} onValueChange={setFilterStatus}>
                  <SelectTrigger className="w-[200px]">
                    <SelectValue placeholder="فلترة حسب الحالة" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="all">جميع الحالات</SelectItem>
                    <SelectItem value="completed">مكتملة</SelectItem>
                    <SelectItem value="pending">قيد الانتظار</SelectItem>
                    <SelectItem value="passed">ناجح</SelectItem>
                    <SelectItem value="failed">راسب</SelectItem>
                  </SelectContent>
                </Select>
              </div>

              {/* الجدول */}
              {loading ? (
                <div className="text-center py-8">جارٍ التحميل...</div>
              ) : filteredRecords.length === 0 ? (
                <div className="text-center py-8 text-muted-foreground">
                  لا توجد سجلات مطابقة
                </div>
              ) : (
                <div className="overflow-x-auto">
                  <Table>
                    <TableHeader>
                      <TableRow>
                        <TableHead className="text-right">الطالب</TableHead>
                        <TableHead className="text-right">الحلقة</TableHead>
                        <TableHead className="text-right">المادة</TableHead>
                        <TableHead className="text-right">المحاولة</TableHead>
                        <TableHead className="text-right">العلامة</TableHead>
                        <TableHead className="text-right">التقدير</TableHead>
                        <TableHead className="text-right">التاريخ</TableHead>
                        <TableHead className="text-right">الأستاذ</TableHead>
                        <TableHead className="text-right">المختبر</TableHead>
                        <TableHead className="text-right">الحالة</TableHead>
                      </TableRow>
                    </TableHeader>
                    <TableBody>
                      {filteredRecords.map(record => {
                        const subjectInfo = getShariaSubject(record.subject_id);
                        return (
                          <TableRow key={record.id}>
                            <TableCell className="font-medium">
                              <div>
                                <div>{record.students?.name}</div>
                                <div className="text-xs text-muted-foreground">
                                  #{record.students?.student_number}
                                </div>
                              </div>
                            </TableCell>
                            <TableCell>{record.students?.circles?.name}</TableCell>
                            <TableCell>
                              <div className="text-sm">
                                {subjectInfo?.displayName || record.subject_id}
                              </div>
                            </TableCell>
                            <TableCell className="text-center">{record.attempt_number}</TableCell>
                            <TableCell className="text-center font-bold">
                              {record.score !== null ? record.score : '-'}
                            </TableCell>
                            <TableCell>
                              {record.grade && (
                                <span
                                  className={`inline-block px-2 py-1 rounded text-xs font-semibold ${
                                    record.grade === 'ناجح'
                                      ? 'bg-green-100 text-green-800'
                                      : 'bg-red-100 text-red-800'
                                  }`}
                                >
                                  {record.grade}
                                </span>
                              )}
                            </TableCell>
                            <TableCell>{record.exam_date}</TableCell>
                            <TableCell className="text-sm">{record.teacher_name || '-'}</TableCell>
                            <TableCell className="text-sm">{record.lab_examiner_name || '-'}</TableCell>
                            <TableCell>
                              <span
                                className={`inline-block px-2 py-1 rounded text-xs font-semibold ${
                                  record.exam_status === 'completed'
                                    ? 'bg-blue-100 text-blue-800'
                                    : record.exam_status === 'in_progress'
                                    ? 'bg-amber-100 text-amber-800'
                                    : 'bg-gray-100 text-gray-800'
                                }`}
                              >
                                {record.exam_status === 'completed'
                                  ? 'مكتمل'
                                  : record.exam_status === 'in_progress'
                                  ? 'قيد التنفيذ'
                                  : 'بالانتظار'}
                              </span>
                            </TableCell>
                          </TableRow>
                        );
                      })}
                    </TableBody>
                  </Table>
                </div>
              )}

              {/* الإحصائيات */}
              <div className="mt-6 grid grid-cols-2 md:grid-cols-4 gap-4">
                <div className="bg-blue-50 border border-blue-200 rounded-lg p-4 text-center">
                  <div className="text-2xl font-bold text-blue-600">
                    {filteredRecords.filter(r => r.exam_status === 'completed').length}
                  </div>
                  <div className="text-xs text-blue-700">اختبارات مكتملة</div>
                </div>
                <div className="bg-green-50 border border-green-200 rounded-lg p-4 text-center">
                  <div className="text-2xl font-bold text-green-600">
                    {filteredRecords.filter(r => r.grade === 'ناجح').length}
                  </div>
                  <div className="text-xs text-green-700">ناجح</div>
                </div>
                <div className="bg-red-50 border border-red-200 rounded-lg p-4 text-center">
                  <div className="text-2xl font-bold text-red-600">
                    {filteredRecords.filter(r => r.grade === 'راسب').length}
                  </div>
                  <div className="text-xs text-red-700">راسب</div>
                </div>
                <div className="bg-amber-50 border border-amber-200 rounded-lg p-4 text-center">
                  <div className="text-2xl font-bold text-amber-600">
                    {filteredRecords.filter(r => r.exam_status !== 'completed').length}
                  </div>
                  <div className="text-xs text-amber-700">قيد الانتظار</div>
                </div>
              </div>
            </CardContent>
          </Card>
        </div>
      </div>
    </ProtectedAdminRoute>
  );
};

export default AdminShariaExamRecords;
