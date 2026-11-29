import { useState, useEffect, useRef } from "react";
import AdminNavbar from "@/components/AdminNavbar";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from "@/components/ui/dialog";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Tooltip, TooltipContent, TooltipProvider, TooltipTrigger } from "@/components/ui/tooltip";
import { Plus, Edit, Trash2, User, Upload, Download, FileUp } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { useToast } from "@/hooks/use-toast";
import { exportToExcel } from "@/lib/exportToExcel";
import * as XLSX from 'xlsx';
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from "@/components/ui/alert-dialog";

interface Student {
  id: string;
  student_number?: number;
  name: string;
  birth_year: number | null;
  photo_url?: string;
  circle_id: string;
  notes?: string;
  circleName?: string;
  teacherName?: string;
  father_name?: string;
  father_job?: string;
  mother_name?: string;
  residence_area?: string;
  contact_number?: string;
  contact_number_2?: string;
  level?: string;
  detailed_level?: string | null;
  family_status?: string | null;
  school_schedule?: string | null;
}

interface Circle {
  id: string;
  name: string;
}

const StudentManagement = () => {
  const [students, setStudents] = useState<Student[]>([]);
  const [circles, setCircles] = useState<Circle[]>([]);
  const [loading, setLoading] = useState(true);
  const [isSubmitting, setIsSubmitting] = useState(false); // حالة جديدة لمنع الضغط المتكرر
  const [isAddDialogOpen, setIsAddDialogOpen] = useState(false);
  const [editingStudent, setEditingStudent] = useState<Student | null>(null);
  const [selectedCircle, setSelectedCircle] = useState<string>("all");
  const [searchQuery, setSearchQuery] = useState("");
  const [deleteDialogOpen, setDeleteDialogOpen] = useState(false);
  const [studentToDelete, setStudentToDelete] = useState<{id: string, name: string} | null>(null);
  const [discontinueReason, setDiscontinueReason] = useState("");
  const [importDialogOpen, setImportDialogOpen] = useState(false);
  const [importLoading, setImportLoading] = useState(false);
  const fileInputRef = useRef<HTMLInputElement>(null);
  const [formData, setFormData] = useState({
    name: "",
    birth_year: "",
    photo_url: "",
    circle_id: "",
    notes: "",
    father_name: "",
    father_job: "",
    mother_name: "",
    residence_area: "",
    contact_number: "",
    contact_number_2: "",
    level: "تلاوة",
    detailed_level: "",
    family_status: "",
    school_schedule: ""
  });
  const { toast } = useToast();

  useEffect(() => {
    fetchStudents();
    fetchCircles();
  }, []);

  const fetchStudents = async () => {
    try {
      const { data, error } = await supabase
        .from('students')
        .select(`
          *,
          circles (
            name,
            teachers (
              name
            )
          )
        `);

      if (error) throw error;

      const studentsWithCircle = data?.map(student => ({
        ...student,
        circleName: student.circles?.name || '',
        teacherName: student.circles?.teachers?.name || ''
      })) || [];

      setStudents(studentsWithCircle);
    } catch (error) {
      console.error('Error fetching students:', error);
      toast({
        title: "خطأ",
        description: "فشل في تحميل بيانات الطلاب",
        variant: "destructive",
      });
    } finally {
      setLoading(false);
    }
  };

  const fetchCircles = async () => {
    try {
      const { data, error } = await supabase
        .from('circles')
        .select('id, name');

      if (error) throw error;
      setCircles(data || []);
    } catch (error) {
      console.error('Error fetching circles:', error);
    }
  };

  const handleInputChange = (field: string, value: string) => {
    setFormData(prev => ({ ...prev, [field]: value }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    
    // منع الضغط المتكرر
    if (isSubmitting) return;
    
    // Validate required fields
    if (!formData.name || !formData.birth_year) {
      toast({
        title: "خطأ",
        description: "يرجى ملء جميع الحقول المطلوبة",
        variant: "destructive",
      });
      return;
    }

    const currentYear = new Date().getFullYear();
    const birthYear = Number(formData.birth_year);
    if (!Number.isInteger(birthYear) || birthYear < 1900 || birthYear > currentYear) {
      toast({
        title: "سنة ميلاد غير صحيحة",
        description: `أدخل سنة بين 1900 و${currentYear}`,
        variant: "destructive",
      });
      return;
    }
    
    setIsSubmitting(true); // تعطيل الزر

    const studentPayload = {
      name: formData.name,
      birth_year: birthYear,
      photo_url: formData.photo_url || null,
      circle_id: formData.circle_id || null,
      notes: formData.notes || null,
      father_name: formData.father_name || null,
      father_job: formData.father_job || null,
      mother_name: formData.mother_name || null,
      residence_area: formData.residence_area || null,
      contact_number: formData.contact_number || null,
      contact_number_2: formData.contact_number_2 || null,
      level: formData.level || null,
      detailed_level: formData.detailed_level.trim() || null,
      family_status: formData.family_status || null,
      school_schedule: formData.school_schedule || null,
    };
    
    try {
      if (editingStudent) {
        // Update existing student
        const { error } = await supabase
          .from('students')
          .update(studentPayload)
          .eq('id', editingStudent.id);

        if (error) {
          console.error('Update error:', error);
          throw error;
        }

        toast({
          title: "تم بنجاح",
          description: "تم تحديث بيانات الطالب بنجاح",
        });
      } else {
        // Add new student
        const { data, error } = await supabase
          .from('students')
          .insert([studentPayload])
          .select();

        if (error) {
          console.error('Insert error:', error);
          throw error;
        }

        toast({
          title: "تم بنجاح",
          description: "تم إضافة الطالب بنجاح",
        });
      }

      await fetchStudents();
      resetForm();
      setIsAddDialogOpen(false);
    } catch (error: any) {
      console.error('Error saving student:', error);
      
      let errorMessage = "فشل في حفظ بيانات الطالب";
      
      // معالجة رسائل الخطأ الشائعة
      if (error?.message?.includes('duplicate')) {
        errorMessage = "الطالب موجود مسبقاً في النظام";
      } else if (error?.message?.includes('foreign key')) {
        errorMessage = "الحلقة المحددة غير موجودة";
      } else if (error?.message) {
        errorMessage = error.message;
      }
      
      toast({
        title: "خطأ",
        description: errorMessage,
        variant: "destructive",
      });
    } finally {
      setIsSubmitting(false); // إعادة تفعيل الزر
    }
  };

  const handleEdit = (student: Student) => {
    setEditingStudent(student);
    setFormData({
      name: student.name,
      birth_year: student.birth_year?.toString() || "",
      photo_url: student.photo_url || "",
      circle_id: student.circle_id,
      notes: student.notes || "",
      father_name: student.father_name || "",
      father_job: student.father_job || "",
      mother_name: student.mother_name || "",
      residence_area: student.residence_area || "",
      contact_number: student.contact_number || "",
      contact_number_2: student.contact_number_2 || "",
      level: student.level || "تلاوة",
      detailed_level: student.detailed_level || "",
      family_status: student.family_status || "",
      school_schedule: student.school_schedule || ""
    });
    setIsAddDialogOpen(true);
  };

  const handleDeleteClick = (student: Student) => {
    setStudentToDelete({ id: student.id, name: student.name });
    setDeleteDialogOpen(true);
  };

  const handleDeleteConfirm = async () => {
    if (!studentToDelete) return;

    try {
      // استدعاء دالة نقل الطالب إلى المنقطعين
      const { data, error } = await supabase.rpc('move_student_to_discontinued', {
        p_student_id: studentToDelete.id,
        p_reason: discontinueReason || null
      });

      if (error) throw error;

      toast({
        title: "تم بنجاح",
        description: `تم نقل الطالب ${studentToDelete.name} إلى قائمة المنقطعين. جميع سجلاته محفوظة.`,
      });

      await fetchStudents();
    } catch (error: any) {
      console.error('Error moving student to discontinued:', error);
      toast({
        title: "خطأ",
        description: error?.message || "فشل في نقل الطالب إلى المنقطعين",
        variant: "destructive",
      });
    } finally {
      setDeleteDialogOpen(false);
      setStudentToDelete(null);
      setDiscontinueReason("");
    }
  };

  const resetForm = () => {
    setFormData({
      name: "",
      birth_year: "",
      photo_url: "",
      circle_id: "",
      notes: "",
      father_name: "",
      father_job: "",
      mother_name: "",
      residence_area: "",
      contact_number: "",
      contact_number_2: "",
      level: "تلاوة",
      detailed_level: "",
      family_status: "",
      school_schedule: ""
    });
    setEditingStudent(null);
    setIsSubmitting(false); // إعادة تعيين حالة الإرسال
  };

  const handleExportAllStudents = async () => {
    try {
      const { data, error } = await supabase
        .from('students')
        .select(`
          *,
          circles ( name )
        `)
        .order('name');

      if (error) throw error;

      const exportData = (data || []).map((s: any, index: number) => ({
        'الرقم': index + 1,
        'رقم الطالب': s.student_number || '-',
        'اسم الطالب': s.name || '-',
        'العمر': typeof s.birth_year === 'number' ? new Date().getFullYear() - s.birth_year : '-',
        'سنة الولادة': s.birth_year ?? '-',
        'الحلقة': s.circles?.name || '-',
        'المستوى': s.level || '-',
        'المستوى التفصيلي': s.detailed_level || '-',
        'الوضع العائلي': s.family_status || '-',
        'الفصل المدرسي': s.school_schedule || '-',
        'اسم الأب': s.father_name || '-',
        'عمل الأب': s.father_job || '-',
        'اسم الأم': s.mother_name || '-',
        'منطقة السكن': s.residence_area || '-',
        'رقم التواصل 1': s.contact_number || '-',
        'رقم التواصل 2': s.contact_number_2 || '-',
        'رابط الصورة': s.photo_url || '-',
        'ملاحظات': s.notes || '-',
      }));

      exportToExcel(exportData, `بيانات_الطلاب_كاملة_${new Date().toLocaleDateString('ar-SA')}`, 'الطلاب');
      toast({
        title: 'تم التصدير بنجاح',
        description: 'تم تصدير جميع معلومات الطلاب إلى ملف Excel',
      });
    } catch (err) {
      console.error('Export students failed:', err);
      toast({
        title: 'خطأ',
        description: 'فشل تصدير بيانات الطلاب',
        variant: 'destructive',
      });
    }
  };

  const handleImportClick = () => {
    fileInputRef.current?.click();
  };

  const handleFileSelect = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;

    if (!file.name.endsWith('.xlsx') && !file.name.endsWith('.xls')) {
      toast({
        title: 'خطأ',
        description: 'يرجى اختيار ملف Excel (.xlsx أو .xls)',
        variant: 'destructive',
      });
      return;
    }

    setImportLoading(true);
    try {
      const data = await file.arrayBuffer();
      const workbook = XLSX.read(data);
      const worksheet = workbook.Sheets[workbook.SheetNames[0]];
      const jsonData = XLSX.utils.sheet_to_json(worksheet);

      if (jsonData.length === 0) {
        toast({
          title: 'خطأ',
          description: 'الملف فارغ أو لا يحتوي على بيانات',
          variant: 'destructive',
        });
        setImportLoading(false);
        return;
      }

      // عرض معاينة البيانات
      console.log('Imported data preview:', jsonData.slice(0, 3));
      
      let successCount = 0;
      let errorCount = 0;
      const errors: string[] = [];

      for (let i = 0; i < jsonData.length; i++) {
        const row: any = jsonData[i];
        
        try {
          const studentName = row['اسم الطالب'] || row['الاسم'] || row['name'];
          const birthYear = row['سنة الولادة'] || row['birth_year'] || row['العمر'];
          const circleName = row['الحلقة'] || row['circle'];
          
          if (!studentName) {
            errors.push(`السطر ${i + 2}: اسم الطالب مفقود`);
            errorCount++;
            continue;
          }

          // البحث عن الحلقة
          let circleId = null;
          if (circleName) {
            const circle = circles.find(c => c.name === circleName);
            if (circle) {
              circleId = circle.id;
            }
          }

          const studentPayload = {
            name: studentName,
            birth_year: birthYear ? parseInt(birthYear.toString()) : null,
            circle_id: circleId,
            father_name: row['اسم الأب'] || row['father_name'] || null,
            father_job: row['عمل الأب'] || row['father_job'] || null,
            mother_name: row['اسم الأم'] || row['mother_name'] || null,
            residence_area: row['منطقة السكن'] || row['residence_area'] || null,
            contact_number: row['رقم التواصل 1'] || row['contact_number'] || null,
            contact_number_2: row['رقم التواصل 2'] || row['contact_number_2'] || null,
            level: row['المستوى'] || row['level'] || 'تلاوة',
            detailed_level: row['المستوى التفصيلي'] || row['detailed_level'] || null,
            family_status: row['الوضع العائلي'] || row['family_status'] || null,
            school_schedule: row['الفصل المدرسي'] || row['school_schedule'] || null,
            notes: row['ملاحظات'] || row['notes'] || null,
            photo_url: row['رابط الصورة'] || row['photo_url'] || null,
          };

          const { error } = await supabase
            .from('students')
            .insert(studentPayload);

          if (error) {
            errors.push(`السطر ${i + 2} (${studentName}): ${error.message}`);
            errorCount++;
          } else {
            successCount++;
          }
        } catch (err: any) {
          errors.push(`السطر ${i + 2}: ${err.message}`);
          errorCount++;
        }
      }

      await fetchStudents();
      
      toast({
        title: 'تم الاستيراد',
        description: `نجح: ${successCount}، فشل: ${errorCount}`,
        variant: successCount > 0 ? 'default' : 'destructive',
      });

      if (errors.length > 0 && errors.length <= 10) {
        console.error('Import errors:', errors);
      }

    } catch (err) {
      console.error('Import failed:', err);
      toast({
        title: 'خطأ في الاستيراد',
        description: 'فشل في قراءة الملف',
        variant: 'destructive',
      });
    } finally {
      setImportLoading(false);
      if (fileInputRef.current) {
        fileInputRef.current.value = '';
      }
    }
  };

  return (
    <div dir="rtl" className="min-h-screen bg-gray-50">
      <AdminNavbar />
      
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="flex justify-between items-center mb-8">
          <h2 className="text-3xl font-bold text-gray-900 text-right">
            إدارة الطلاب
          </h2>
          <Dialog open={isAddDialogOpen} onOpenChange={(open) => {
            setIsAddDialogOpen(open);
            if (!open) resetForm();
          }}>
            <DialogTrigger asChild>
              <Button className="bg-emerald-600 hover:bg-emerald-700">
                <Plus className="w-4 h-4 mr-2" />
                إضافة طالب جديد
              </Button>
            </DialogTrigger>
            <DialogContent dir="rtl" className="max-w-2xl max-h-[85vh] overflow-y-auto">
              <DialogHeader>
                <DialogTitle className="text-right">
                  {editingStudent ? "تعديل بيانات الطالب" : "إضافة طالب جديد"}
                </DialogTitle>
              </DialogHeader>
              <form onSubmit={handleSubmit} className="space-y-4">
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <Label htmlFor="name" className="text-right block">اسم الطالب</Label>
                    <Input
                      id="name"
                      value={formData.name}
                      onChange={(e) => handleInputChange("name", e.target.value)}
                      placeholder="أدخل اسم الطالب"
                      className="text-right"
                      required
                    />
                  </div>
                  <div className="space-y-2">
                    <Label htmlFor="birth_year" className="text-right block">سنة الولادة *</Label>
                    <Input
                      id="birth_year"
                      type="number"
                      min="1900"
                      max={new Date().getFullYear()}
                      step="1"
                      value={formData.birth_year}
                      onChange={(e) => handleInputChange("birth_year", e.target.value)}
                      placeholder="مثال: 2005"
                      className="text-right"
                      required
                    />
                    <p className="text-sm text-muted-foreground">
                      العمر الحالي: {formData.birth_year && Number(formData.birth_year) <= new Date().getFullYear() ? new Date().getFullYear() - Number(formData.birth_year) : "-"} سنة
                    </p>
                  </div>
                </div>
                
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <Label htmlFor="circle" className="text-right block">الحلقة</Label>
                    <Select value={formData.circle_id || "none"} onValueChange={(value) => handleInputChange("circle_id", value === "none" ? "" : value)}>
                      <SelectTrigger className="text-right bg-background">
                        <SelectValue placeholder="اختر الحلقة" />
                      </SelectTrigger>
                      <SelectContent className="bg-background z-50">
                        <SelectItem value="none">بدون حلقة</SelectItem>
                        {circles.map((circle) => (
                          <SelectItem key={circle.id} value={circle.id}>
                            {circle.name}
                          </SelectItem>
                        ))}
                      </SelectContent>
                    </Select>
                  </div>
                  
                  <div className="space-y-2">
                    <Label htmlFor="level" className="text-right block">مستوى الطالب</Label>
                    <Select value={formData.level || "none"} onValueChange={(value) => handleInputChange("level", value === "none" ? "" : value)}>
                      <SelectTrigger className="text-right bg-background">
                        <SelectValue placeholder="اختر المستوى" />
                      </SelectTrigger>
                      <SelectContent className="bg-background z-50">
                        <SelectItem value="none">بدون مستوى</SelectItem>
                        <SelectItem value="حافظ">حافظ</SelectItem>
                        <SelectItem value="تلاوة">تلاوة</SelectItem>
                        <SelectItem value="تمهيدي">تمهيدي</SelectItem>
                      </SelectContent>
                    </Select>
                  </div>
                </div>

                <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
                  <div className="space-y-2">
                    <Label htmlFor="detailed_level" className="text-right block">المستوى التفصيلي</Label>
                    <Input
                      id="detailed_level"
                      value={formData.detailed_level}
                      onChange={(e) => handleInputChange("detailed_level", e.target.value)}
                      placeholder="مثال: حافظ الجزء الخامس"
                      className="text-right"
                    />
                  </div>
                  <div className="space-y-2">
                    <Label htmlFor="family_status" className="text-right block">الوضع العائلي</Label>
                    <Select value={formData.family_status || "none"} onValueChange={(value) => handleInputChange("family_status", value === "none" ? "" : value)}>
                      <SelectTrigger id="family_status" className="text-right bg-background">
                        <SelectValue placeholder="اختر الوضع العائلي" />
                      </SelectTrigger>
                      <SelectContent className="bg-background z-50">
                        <SelectItem value="none">غير محدد</SelectItem>
                        <SelectItem value="يعيش مع الوالدين">يعيش مع الوالدين</SelectItem>
                        <SelectItem value="يتيم الأب">يتيم الأب</SelectItem>
                        <SelectItem value="يتيم الأم">يتيم الأم</SelectItem>
                        <SelectItem value="يتيم الوالدين">يتيم الوالدين</SelectItem>
                        <SelectItem value="يعيش مع أحد الأقارب">يعيش مع أحد الأقارب</SelectItem>
                        <SelectItem value="أخرى">أخرى</SelectItem>
                      </SelectContent>
                    </Select>
                  </div>
                </div>

                <div className="space-y-2">
                  <Label htmlFor="school_schedule" className="text-right block">الفصل المدرسي</Label>
                  <Select value={formData.school_schedule || "none"} onValueChange={(value) => handleInputChange("school_schedule", value === "none" ? "" : value)}>
                    <SelectTrigger id="school_schedule" className="text-right bg-background">
                      <SelectValue placeholder="اختر الفصل المدرسي" />
                    </SelectTrigger>
                    <SelectContent className="bg-background z-50">
                      <SelectItem value="none">غير محدد</SelectItem>
                      <SelectItem value="صباحي فصل أول">صباحي فصل أول</SelectItem>
                      <SelectItem value="مسائي فصل أول">مسائي فصل أول</SelectItem>
                      <SelectItem value="صباحي دائم">صباحي دائم</SelectItem>
                      <SelectItem value="مسائي دائم">مسائي دائم</SelectItem>
                    </SelectContent>
                  </Select>
                </div>

                <div className="space-y-2">
                  <Label htmlFor="photo" className="text-right block">رابط الصورة</Label>
                  <div className="flex space-x-2 space-x-reverse">
                    <Input
                      id="photo"
                      value={formData.photo_url}
                      onChange={(e) => handleInputChange("photo_url", e.target.value)}
                      placeholder="أدخل رابط صورة الطالب"
                      className="text-right flex-1"
                    />
                    <Button type="button" variant="outline" size="sm">
                      <Upload className="w-4 h-4" />
                    </Button>
                  </div>
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <Label htmlFor="father_name" className="text-right block">اسم الأب</Label>
                    <Input
                      id="father_name"
                      value={formData.father_name}
                      onChange={(e) => handleInputChange("father_name", e.target.value)}
                      placeholder="أدخل اسم الأب"
                      className="text-right"
                    />
                  </div>
                  <div className="space-y-2">
                    <Label htmlFor="father_job" className="text-right block">عمل الأب</Label>
                    <Input
                      id="father_job"
                      value={formData.father_job}
                      onChange={(e) => handleInputChange("father_job", e.target.value)}
                      placeholder="أدخل عمل الأب"
                      className="text-right"
                    />
                  </div>
                </div>

                <div className="space-y-2">
                  <Label htmlFor="mother_name" className="text-right block">اسم الأم</Label>
                  <Input
                    id="mother_name"
                    value={formData.mother_name}
                    onChange={(e) => handleInputChange("mother_name", e.target.value)}
                    placeholder="أدخل اسم الأم"
                    className="text-right"
                  />
                </div>

                <div className="space-y-2">
                  <Label htmlFor="residence_area" className="text-right block">منطقة السكن</Label>
                  <Input
                    id="residence_area"
                    value={formData.residence_area}
                    onChange={(e) => handleInputChange("residence_area", e.target.value)}
                    placeholder="أدخل منطقة السكن"
                    className="text-right"
                  />
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <Label htmlFor="contact_number" className="text-right block">رقم التواصل 1</Label>
                    <Input
                      id="contact_number"
                      value={formData.contact_number}
                      onChange={(e) => handleInputChange("contact_number", e.target.value)}
                      placeholder="أدخل رقم التواصل الأول"
                      className="text-right"
                      dir="ltr"
                    />
                  </div>
                  <div className="space-y-2">
                    <Label htmlFor="contact_number_2" className="text-right block">رقم التواصل 2</Label>
                    <Input
                      id="contact_number_2"
                      value={formData.contact_number_2}
                      onChange={(e) => handleInputChange("contact_number_2", e.target.value)}
                      placeholder="أدخل رقم التواصل الثاني"
                      className="text-right"
                      dir="ltr"
                    />
                  </div>
                </div>

                <div className="space-y-2">
                  <Label htmlFor="notes" className="text-right block">ملاحظات</Label>
                  <Textarea
                    id="notes"
                    value={formData.notes}
                    onChange={(e) => handleInputChange("notes", e.target.value)}
                    placeholder="أدخل ملاحظات حول الطالب"
                    className="text-right"
                    rows={3}
                  />
                </div>

                <div className="sticky bottom-0 bg-background border-t -mx-6 px-6 pt-4 flex justify-end space-x-2 space-x-reverse">
                  <Button
                    type="button"
                    variant="outline"
                    onClick={() => setIsAddDialogOpen(false)}
                    disabled={isSubmitting}
                  >
                    إلغاء
                  </Button>
                  <Button 
                    type="submit" 
                    className="bg-emerald-600 hover:bg-emerald-700"
                    disabled={isSubmitting}
                  >
                    {isSubmitting ? (
                      <>
                        <span className="ml-2">جاري الحفظ...</span>
                        <span className="animate-spin">⏳</span>
                      </>
                    ) : (
                      editingStudent ? "تحديث" : "إضافة"
                    )}
                  </Button>
                </div>
              </form>
            </DialogContent>
          </Dialog>

        </div>

        <Card>
          <CardHeader>
            <div className="flex flex-col gap-4">
              <CardTitle className="text-right">قائمة الطلاب المسجلين</CardTitle>
              <div className="flex gap-4">
                <div className="flex-1">
                  <Input
                    placeholder="ابحث عن طالب..."
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="text-right"
                  />
                </div>
                <div className="w-64">
                  <Select value={selectedCircle} onValueChange={setSelectedCircle}>
                    <SelectTrigger className="text-right">
                      <SelectValue placeholder="فلترة حسب الحلقة" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">جميع الحلقات</SelectItem>
                      {circles.map((circle) => (
                        <SelectItem key={circle.id} value={circle.id}>
                          {circle.name}
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </Select>
                </div>
              </div>
              <div className="flex gap-2 flex-wrap">
                <Button onClick={handleExportAllStudents} className="gap-2 bg-primary hover:bg-primary/90">
                  <Download className="w-4 h-4" />
                  تصدير
                </Button>
                <Button onClick={handleImportClick} variant="outline" className="gap-2 border-2" disabled={importLoading}>
                  <FileUp className="w-4 h-4" />
                  {importLoading ? 'جاري الاستيراد...' : 'استيراد Excel'}
                </Button>
                <TooltipProvider>
                  <Tooltip>
                    <TooltipTrigger asChild>
                      <Button 
                        onClick={() => {
                          const link = document.createElement('a');
                          link.href = '/نموذج_استيراد_طلاب.csv';
                          link.download = 'نموذج_استيراد_طلاب.csv';
                          link.click();
                        }}
                        variant="secondary" 
                        className="gap-2 bg-secondary/20 hover:bg-secondary/30 border border-secondary/50"
                      >
                        <Download className="w-4 h-4" />
                        📥 تنزيل النموذج
                      </Button>
                    </TooltipTrigger>
                    <TooltipContent side="bottom" className="text-sm">
                      <p>تنزيل ملف Excel نموذجي لاستيراد الطلاب</p>
                    </TooltipContent>
                  </Tooltip>
                </TooltipProvider>
                <input
                  ref={fileInputRef}
                  type="file"
                  accept=".xlsx,.xls"
                  onChange={handleFileSelect}
                  className="hidden"
                />
              </div>
            </div>
          </CardHeader>
          <CardContent>
            <div className="w-full overflow-x-auto" dir="rtl">
            <Table dir="rtl">
              <TableHeader>
                <TableRow className="bg-primary/5">
                  <TableHead className="text-right font-bold">الصورة</TableHead>
                  <TableHead className="text-center font-bold">الرقم التسلسلي</TableHead>
                  <TableHead className="text-right font-bold">الاسم</TableHead>
                  <TableHead className="text-right font-bold">الأستاذ</TableHead>
                  <TableHead className="text-right font-bold">الحلقة</TableHead>
                  <TableHead className="text-right font-bold">تفاصيل الطالب</TableHead>
                  <TableHead className="text-right font-bold">المستوى</TableHead>
                  <TableHead className="text-right font-bold">ملاحظات</TableHead>
                  <TableHead className="text-right font-bold">الإجراءات</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {loading ? (
                  <TableRow>
                    <TableCell colSpan={9} className="text-center py-8 text-muted-foreground">
                      جاري تحميل الطلاب...
                    </TableCell>
                  </TableRow>
                ) : students.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={9} className="text-center py-8 text-muted-foreground">
                      لا يوجد طلاب مسجلين
                    </TableCell>
                  </TableRow>
                ) : (
                  students
                    .filter(student => {
                      const matchesCircle = selectedCircle === "all" || student.circle_id === selectedCircle;
                      const matchesSearch = searchQuery === "" || 
                        student.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
                        student.father_name?.toLowerCase().includes(searchQuery.toLowerCase()) ||
                        student.mother_name?.toLowerCase().includes(searchQuery.toLowerCase());
                      return matchesCircle && matchesSearch;
                    })
                    .map((student) => (
                    <TableRow key={student.id}>
                      <TableCell>
                        {student.photo_url ? (
                          <img 
                            src={student.photo_url} 
                            alt={student.name}
                            className="w-12 h-12 rounded-full object-cover border-2 border-primary/20"
                            onError={(e) => {
                              e.currentTarget.style.display = 'none';
                              e.currentTarget.nextElementSibling?.classList.remove('hidden');
                            }}
                          />
                        ) : null}
                        <div className={`w-12 h-12 bg-gradient-to-br from-primary/20 to-primary/10 rounded-full flex items-center justify-center ${student.photo_url ? 'hidden' : ''}`}>
                          <User className="w-6 h-6 text-primary" />
                        </div>
                      </TableCell>
                      <TableCell className="text-center">
                        <span className="inline-flex items-center justify-center px-3 py-1 rounded-full bg-primary/10 text-primary font-bold">
                          {student.student_number || '-'}
                        </span>
                      </TableCell>
                      <TableCell className="text-right font-medium">
                        <a 
                          href={`/student/${student.student_number}`}
                          className="text-primary hover:underline"
                          target="_blank"
                          rel="noopener noreferrer"
                        >
                          {student.name}
                        </a>
                      </TableCell>
                      <TableCell className="text-right">
                        {student.teacherName || '-'}
                      </TableCell>
                      <TableCell className="text-right">{student.circleName}</TableCell>
                      <TableCell className="min-w-48 text-right text-sm">
                        <div>{student.detailed_level || '-'}</div>
                        <div className="text-muted-foreground">{student.family_status || '-'}</div>
                        <div className="text-muted-foreground">{student.school_schedule || '-'}</div>
                      </TableCell>
                      <TableCell className="text-right">
                        <span className={`px-2 py-1 rounded text-xs font-medium ${
                          student.level === 'حافظ' ? 'bg-green-100 text-green-800' :
                          student.level === 'تلاوة' ? 'bg-blue-100 text-blue-800' :
                          'bg-yellow-100 text-yellow-800'
                        }`}>
                          {student.level || 'تلاوة'}
                        </span>
                      </TableCell>
                      <TableCell className="text-right">{student.notes || '-'}</TableCell>
                      <TableCell>
                        <div className="flex space-x-2 space-x-reverse">
                          <Button
                            size="sm"
                            variant="outline"
                            onClick={() => handleEdit(student)}
                          >
                            <Edit className="w-4 h-4" />
                          </Button>
                          <Button
                            size="sm"
                            variant="outline"
                            onClick={() => handleDeleteClick(student)}
                            className="text-red-600 hover:text-red-700"
                          >
                            <Trash2 className="w-4 h-4" />
                          </Button>
                        </div>
                      </TableCell>
                    </TableRow>
                  ))
                )}
              </TableBody>
            </Table>
            </div>
          </CardContent>
        </Card>
      </div>

      <AlertDialog open={deleteDialogOpen} onOpenChange={setDeleteDialogOpen}>
        <AlertDialogContent className="max-w-md">
          <AlertDialogHeader>
            <AlertDialogTitle className="text-right">تأكيد نقل الطالب إلى المنقطعين</AlertDialogTitle>
            <AlertDialogDescription className="text-right space-y-4">
              <p>
                هل أنت متأكد من نقل الطالب <span className="font-bold text-foreground">{studentToDelete?.name}</span> إلى قائمة المنقطعين؟
              </p>
              <p className="text-sm text-muted-foreground">
                ملاحظة: لن يتم حذف أي بيانات. سيتم نقل الطالب إلى قائمة المنقطعين مع الحفاظ على جميع سجلاته (الحضور، الأعمال، الاختبارات، النقاط).
              </p>
              <div className="space-y-2">
                <Label htmlFor="reason" className="text-right block">سبب الانقطاع (اختياري)</Label>
                <Textarea
                  id="reason"
                  value={discontinueReason}
                  onChange={(e) => setDiscontinueReason(e.target.value)}
                  placeholder="مثال: انتقل إلى مدينة أخرى، ظروف عائلية، إلخ..."
                  className="text-right"
                  rows={3}
                />
              </div>
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter className="flex gap-2">
            <AlertDialogCancel onClick={() => {
              setDeleteDialogOpen(false);
              setStudentToDelete(null);
              setDiscontinueReason("");
            }}>
              إلغاء
            </AlertDialogCancel>
            <AlertDialogAction
              onClick={handleDeleteConfirm}
              className="bg-red-600 hover:bg-red-700"
            >
              نعم، نقل إلى المنقطعين
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  );
};

export default StudentManagement;
