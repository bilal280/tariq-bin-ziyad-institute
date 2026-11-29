import { useState, useEffect } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Label } from "@/components/ui/label";
import TeacherNavbar from "@/components/TeacherNavbar";
import ProtectedTeacherRoute from "@/components/ProtectedTeacherRoute";
import { supabase } from "@/integrations/supabase/client";
import { useToast } from "@/hooks/use-toast";
import { Send, UserSearch } from "lucide-react";
import { SHARIA_GROUPS, getAllShariaSubjects, getShariaSubject, type ShariaSubject } from "@/lib/shariaConstants";

interface Student {
  id: string;
  name: string;
  level: string;
  circle_id: string;
  circles?: {
    name: string;
  };
}

const ShariaExamManagement = () => {
  const [students, setStudents] = useState<Student[]>([]);
  const [selectedStudentId, setSelectedStudentId] = useState("");
  const [selectedSubjectId, setSelectedSubjectId] = useState("");
  const [studentName, setStudentName] = useState("");
  const [loading, setLoading] = useState(false);
  const { toast } = useToast();

  const allSubjects = getAllShariaSubjects();

  useEffect(() => {
    fetchTeacherStudents();
  }, []);

  const fetchTeacherStudents = async () => {
    try {
      const teacherData = localStorage.getItem("teacher");
      if (!teacherData) return;
      const teacher = JSON.parse(teacherData);

      // جلب جميع حلقات الأستاذ
      const { data: circles, error: circlesError } = await supabase
        .from('circles')
        .select('id')
        .eq('teacher_id', teacher.id);

      if (circlesError) throw circlesError;
      
      const circleIds = circles?.map(c => c.id) || [];
      
      if (circleIds.length === 0) {
        setStudents([]);
        return;
      }

      // جلب طلاب التلاوة فقط من جميع حلقات الأستاذ
      const { data, error } = await supabase
        .from('students')
        .select('id, name, level, circle_id, circles(name)')
        .in('circle_id', circleIds)
        .eq('level', 'تلاوة')
        .order('name');

      if (error) throw error;
      setStudents(data || []);
    } catch (error) {
      console.error('Error fetching students:', error);
      toast({
        title: "خطأ",
        description: "فشل في تحميل الطلاب",
        variant: "destructive",
      });
    }
  };

  const handleStudentSelect = () => {
    if (!selectedStudentId) return;
    const student = students.find(s => s.id === selectedStudentId);
    if (student) {
      setStudentName(student.name);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();

    if (!selectedStudentId || !selectedSubjectId) {
      toast({
        title: "خطأ",
        description: "يرجى اختيار الطالب والمادة",
        variant: "destructive",
      });
      return;
    }

    const student = students.find(s => s.id === selectedStudentId);
    if (!student) {
      toast({
        title: "خطأ",
        description: "الطالب المختار غير موجود",
        variant: "destructive",
      });
      return;
    }

    setLoading(true);

    try {
      // التحقق من وجود اختبار مفتوح للطالب
      const { data: activeExams } = await supabase
        .from('student_sharia_exams')
        .select('id')
        .eq('student_id', selectedStudentId)
        .in('exam_status', ['queued', 'in_progress']);

      if (activeExams && activeExams.length > 0) {
        toast({
          title: "لدى الطالب اختبار مفتوح",
          description: "أنهِ الاختبار الموجود في قائمة الانتظار قبل إرسال اختبار آخر",
          variant: "destructive",
        });
        setLoading(false);
        return;
      }

      // حساب رقم المحاولة
      const { data: previousAttempts } = await supabase
        .from('student_sharia_exams')
        .select('attempt_number')
        .eq('student_id', selectedStudentId)
        .eq('subject_id', selectedSubjectId)
        .order('attempt_number', { ascending: false })
        .limit(1);

      const nextAttempt = previousAttempts && previousAttempts.length > 0 
        ? previousAttempts[0].attempt_number + 1 
        : 1;

      // الحصول على اسم الأستاذ
      const teacherData = localStorage.getItem('teacher');
      const teacher = teacherData ? JSON.parse(teacherData) : null;
      const teacherName = teacher?.name || null;

      // إنشاء سجل الاختبار
      const { error: insertError } = await supabase
        .from('student_sharia_exams')
        .insert({
          student_id: selectedStudentId,
          circle_id: student.circle_id,
          subject_id: selectedSubjectId,
          exam_status: 'queued',
          attempt_number: nextAttempt,
          exam_date: new Date().toISOString().split('T')[0],
          teacher_name: teacherName
        });

      if (insertError) throw insertError;

      toast({
        title: "تم إرسال الطالب للاختبار",
        description: `تم إرسال ${studentName} لاختبار ${getAllShariaSubjects().find(s => s.id === selectedSubjectId)?.displayName}`,
      });

      // إعادة تعيين النموذج
      setSelectedStudentId("");
      setSelectedSubjectId("");
      setStudentName("");

    } catch (error) {
      console.error('Error submitting exam:', error);
      toast({
        title: "خطأ",
        description: "فشل في إرسال الطالب للاختبار",
        variant: "destructive",
      });
    } finally {
      setLoading(false);
    }
  };

  return (
    <ProtectedTeacherRoute>
      <div className="min-h-screen bg-gradient-to-br from-slate-50 to-blue-50" dir="rtl">
        <TeacherNavbar />
        <div className="container mx-auto p-4 space-y-6">
          <Card className="shadow-md">
            <CardHeader className="bg-blue-600 text-white pb-4">
              <CardTitle className="text-2xl flex items-center gap-2">
                <Send className="h-6 w-6" />
                إرسال طالب لاختبار مادة شرعية
              </CardTitle>
            </CardHeader>
            <CardContent className="p-6">
              <form onSubmit={handleSubmit} className="space-y-6">
                {/* اختيار الطالب */}
                <div className="space-y-2">
                  <Label className="text-lg font-semibold">اختر الطالب (طلاب التلاوة فقط)</Label>
                  <div className="flex gap-2">
                    <Select 
                      value={selectedStudentId} 
                      onValueChange={setSelectedStudentId}
                    >
                      <SelectTrigger className="flex-1 h-12">
                        <SelectValue placeholder="اختر الطالب من حلقاتك" />
                      </SelectTrigger>
                      <SelectContent className="max-h-[300px]">
                        {students.map(student => (
                          <SelectItem key={student.id} value={student.id}>
                            <div className="flex items-center justify-between w-full gap-4">
                              <span className="font-medium">{student.name}</span>
                              <span className="text-xs text-muted-foreground">
                                {(student as any).circles?.name}
                              </span>
                            </div>
                          </SelectItem>
                        ))}
                      </SelectContent>
                    </Select>
                    <Button
                      type="button"
                      variant="outline"
                      onClick={handleStudentSelect}
                      disabled={!selectedStudentId}
                      className="h-12 px-4"
                    >
                      <UserSearch className="h-5 w-5" />
                    </Button>
                  </div>
                  {students.length === 0 && (
                    <p className="text-sm text-amber-600 bg-amber-50 border border-amber-200 rounded p-3">
                      ⚠️ لا يوجد طلاب تلاوة في حلقاتك
                    </p>
                  )}
                </div>

                {/* اختيار المادة */}
                <div className="space-y-2">
                  <Label className="text-lg font-semibold">اختر المادة الشرعية</Label>
                  <Select value={selectedSubjectId} onValueChange={setSelectedSubjectId}>
                    <SelectTrigger className="h-12">
                      <SelectValue placeholder="اختر المادة" />
                    </SelectTrigger>
                    <SelectContent className="max-h-[400px]">
                      {SHARIA_GROUPS.map(group => (
                        <div key={group.id}>
                          <div className="px-2 py-2 text-xs font-semibold text-muted-foreground bg-muted/50">
                            {group.name} - مطلوبة قبل: {group.requiredBeforeStage}
                          </div>
                          {group.subjects.map(subject => (
                            <SelectItem key={subject.id} value={subject.id} className="pr-6">
                              {subject.displayName}
                            </SelectItem>
                          ))}
                        </div>
                      ))}
                    </SelectContent>
                  </Select>
                </div>

                {/* معلومات توضيحية */}
                {selectedSubjectId && (
                  <div className="bg-blue-50 border-r-4 border-blue-500 rounded-lg p-4">
                    <p className="text-sm font-semibold text-blue-900 mb-1">
                      📚 معلومات المادة المختارة
                    </p>
                    <p className="text-xs text-blue-700">
                      {getShariaSubject(selectedSubjectId)?.displayName}
                    </p>
                  </div>
                )}

                {/* زر الإرسال */}
                <Button
                  type="submit"
                  className="w-full h-12 text-lg bg-blue-600 hover:bg-blue-700"
                  disabled={loading || !selectedStudentId || !selectedSubjectId}
                >
                  <Send className="ml-2 h-5 w-5" />
                  {loading ? "جاري الإرسال..." : "إرسال الطالب للاختبار"}
                </Button>
              </form>
            </CardContent>
          </Card>
        </div>
      </div>
    </ProtectedTeacherRoute>
  );
};

export default ShariaExamManagement;
