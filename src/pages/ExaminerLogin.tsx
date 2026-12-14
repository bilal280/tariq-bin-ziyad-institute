import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Card, CardContent, CardHeader, CardTitle, CardDescription } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Label } from "@/components/ui/label";
import { useToast } from "@/hooks/use-toast";
import { supabase } from "@/integrations/supabase/client";
import { ClipboardCheck, LogIn } from "lucide-react";
import { useEffect } from "react";

interface LabExaminer {
  id: string;
  name: string;
}

const ExaminerLogin = () => {
  const [examiners, setExaminers] = useState<LabExaminer[]>([]);
  const [selectedExaminerId, setSelectedExaminerId] = useState("");
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();
  const { toast } = useToast();

  useEffect(() => {
    // التحقق من تسجيل الدخول المسبق
    const examinerData = localStorage.getItem("examiner");
    if (examinerData) {
      navigate("/examiner");
      return;
    }
    
    fetchExaminers();
  }, [navigate]);

  const fetchExaminers = async () => {
    try {
      const { data, error } = await supabase
        .from('lab_examiners')
        .select('id, name')
        .order('name');

      if (error) throw error;
      setExaminers(data || []);
    } catch (error) {
      console.error('Error fetching examiners:', error);
      toast({
        title: "خطأ",
        description: "فشل في تحميل أسماء المختبرين",
        variant: "destructive",
      });
    }
  };

  const handleLogin = () => {
    if (!selectedExaminerId) {
      toast({
        title: "تنبيه",
        description: "يرجى اختيار اسم المختبر",
        variant: "destructive",
      });
      return;
    }

    setLoading(true);
    
    const selectedExaminer = examiners.find(e => e.id === selectedExaminerId);
    if (!selectedExaminer) {
      toast({
        title: "خطأ",
        description: "لم يتم العثور على المختبر المحدد",
        variant: "destructive",
      });
      setLoading(false);
      return;
    }

    // حفظ بيانات المختبر في localStorage
    localStorage.setItem("examiner", JSON.stringify({
      id: selectedExaminer.id,
      name: selectedExaminer.name,
    }));

    toast({
      title: "تم تسجيل الدخول",
      description: `أهلاً ${selectedExaminer.name}`,
    });

    // الانتقال لصفحة المختبر
    navigate("/examiner");
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 via-indigo-50 to-purple-50 flex items-center justify-center p-4">
      <Card className="w-full max-w-md shadow-2xl border-2 border-primary/20">
        <CardHeader className="text-center space-y-4 bg-gradient-to-r from-blue-600 to-indigo-600 text-white rounded-t-lg pb-8">
          <div className="flex justify-center">
            <div className="bg-white/20 p-4 rounded-full">
              <ClipboardCheck className="w-16 h-16" />
            </div>
          </div>
          <div>
            <CardTitle className="text-3xl font-bold">تسجيل دخول المختبر</CardTitle>
            <CardDescription className="text-blue-100 mt-2">
              اختر اسمك للدخول إلى صفحة الاختبارات
            </CardDescription>
          </div>
        </CardHeader>

        <CardContent className="p-8 space-y-6">
          <div className="space-y-3">
            <Label htmlFor="examiner-select" className="text-lg font-semibold text-right block">
              اختر اسم المختبر
            </Label>
            <Select value={selectedExaminerId} onValueChange={setSelectedExaminerId}>
              <SelectTrigger 
                id="examiner-select" 
                className="text-right h-14 text-lg border-2 hover:border-primary transition-colors"
              >
                <SelectValue placeholder="اختر اسمك من القائمة" />
              </SelectTrigger>
              <SelectContent className="max-h-[300px]">
                {examiners.length === 0 ? (
                  <div className="p-4 text-center text-muted-foreground">
                    لا يوجد مختبرون
                  </div>
                ) : (
                  examiners.map((examiner) => (
                    <SelectItem 
                      key={examiner.id} 
                      value={examiner.id}
                      className="text-lg py-3 cursor-pointer"
                    >
                      {examiner.name}
                    </SelectItem>
                  ))
                )}
              </SelectContent>
            </Select>
          </div>

          <Button
            onClick={handleLogin}
            disabled={loading || !selectedExaminerId}
            className="w-full h-14 text-lg font-bold bg-gradient-to-r from-blue-600 to-indigo-600 hover:from-blue-700 hover:to-indigo-700 transition-all shadow-lg"
          >
            <LogIn className="w-5 h-5 ml-2" />
            {loading ? "جارٍ تسجيل الدخول..." : "تسجيل الدخول"}
          </Button>

          <div className="pt-4 border-t">
            <Button
              onClick={() => navigate("/")}
              variant="ghost"
              className="w-full text-muted-foreground hover:text-primary"
            >
              العودة للصفحة الرئيسية
            </Button>
          </div>
        </CardContent>
      </Card>
    </div>
  );
};

export default ExaminerLogin;
